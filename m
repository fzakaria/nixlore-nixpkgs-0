From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkward: init at 0.8.3
Date: Mon, 27 Jul 2026 22:56:12 +0000
Message-ID: <544035.rc3661490916@nixpkgs.nixlore.dev>
In-Reply-To: <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev> <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035#discussion_r3661490916
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkward/package.nix b/pkgs/by-name/rk/rkward/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    packages = with rPackages; [
> +      R2HTML
> +      rmarkdown
> +    ];
> +  },
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
This pattern is now the preferred one in nixpkgs.
