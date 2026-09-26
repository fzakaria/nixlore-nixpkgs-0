From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: 5.1.22 -> 5.1.23, use finalAttrs, enable structuredAttrs
Date: Sat, 26 Sep 2026 13:02:17 +0000
Message-ID: <566817.rc4111442357@nixpkgs.nixlore.dev>
In-Reply-To: <566817.patch.6a5313a96312@nixpkgs.nixlore.dev>
References: <566817@nixpkgs.nixlore.dev> <566817.patch.6a5313a96312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566817#discussion_r4111442357
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5/package.nix b/pkgs/by-name/fc/fcitx5/package.nix
> @@ -44,15 +44,15 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "fcitx";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-t0Xn15su7nij9ll7EbQeIC75ScSwCoPOgPtTbuP4xN8=";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
