From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic{,-unwrapped}: adopt, bump to electron_39
Date: Mon, 26 Jan 2026 16:42:31 +0000
Message-ID: <484034.rc2728369179@nixpkgs.nixlore.dev>
In-Reply-To: <484034.patch.576fc015bd67@nixpkgs.nixlore.dev>
References: <484034@nixpkgs.nixlore.dev> <484034.patch.576fc015bd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484034#discussion_r2728369179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -37,16 +40,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      patches
> +      ;
> +    inherit pnpm;
> +    fetcherVersion = 2;

```suggestion
    fetcherVersion = 3;
```
might as well go to 3
