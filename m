From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sextractor: init at unstable-2026-03-11
Date: Mon, 15 Jun 2026 06:17:19 +0000
Message-ID: <498950.rc3411374257@nixpkgs.nixlore.dev>
In-Reply-To: <498950.patch.c1996c29ac6c@nixpkgs.nixlore.dev>
References: <498950@nixpkgs.nixlore.dev> <498950.patch.c1996c29ac6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498950#discussion_r3411374257
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sextractor/package.nix b/pkgs/by-name/se/sextractor/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    openblas
> +    fftwFloat
> +    cfitsio
> +  ];
> +
> +  configureFlags = [ "--enable-openblas" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
A narrower scope is preferred; please move `lib` to only be used where necessary. See #371862.
