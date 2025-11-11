From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Tue, 11 Nov 2025 00:00:45 +0000
Message-ID: <453248.rc2512368324@nixpkgs.nixlore.dev>
In-Reply-To: <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev> <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#discussion_r2512368324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
> @@ -16,15 +17,15 @@ let
> [...]
> -  tag = "v${version}";
> +  tag = "v${finalAttrs.version}";
>  
>    src = fetchFromGitHub {
>      owner = "regclient";
>      repo = "regclient";
> -    rev = tag;
> +    rev = finalAttrs.tag;

```suggestion
    tag = "v${finalAttrs.version}";
```
