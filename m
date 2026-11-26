From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandwhich: use finalAttrs, remove unused function arg
Date: Thu, 26 Nov 2026 19:48:25 +0000
Message-ID: <593681.rc4712813145@nixpkgs.nixlore.dev>
In-Reply-To: <593681.patch.c20569681a26@nixpkgs.nixlore.dev>
References: <593681@nixpkgs.nixlore.dev> <593681.patch.c20569681a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593681#discussion_r4712813145
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandwhich/package.nix b/pkgs/by-name/ba/bandwhich/package.nix
> @@ -1,20 +1,19 @@
> [...]
>    pname = "bandwhich";
>    version = "0.23.1";
>  
>    src = fetchFromGitHub {
>      owner = "imsnif";
>      repo = "bandwhich";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
