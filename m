From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.svgdigitizer: relax pillow dependency
Date: Sun, 15 Nov 2026 19:56:32 +0000
Message-ID: <588709.rc4579973248@nixpkgs.nixlore.dev>
In-Reply-To: <588709.patch.a881a57207db@nixpkgs.nixlore.dev>
References: <588709@nixpkgs.nixlore.dev> <588709.patch.a881a57207db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588709#discussion_r4579973248
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
> @@ -84,6 +84,9 @@ buildPythonPackage (finalAttrs: {
>    ];
> 
>    meta = {
> +    # depends on pillow<13.0.0
> +    # upstream issue: https://github.com/echemdb/svgdigitizer/issues/330
> +    broken = true;

Thanks for the PR and the upstream issue. Upstream is pretty active so it seems - let's give them a few days to fix this.
