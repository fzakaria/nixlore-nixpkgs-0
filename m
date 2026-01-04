From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.drawsvg: modernize
Date: Sun, 04 Jan 2026 23:19:05 +0000
Message-ID: <476975.rc2659999821@nixpkgs.nixlore.dev>
In-Reply-To: <476975.patch.457ef782e0fa@nixpkgs.nixlore.dev>
References: <476975@nixpkgs.nixlore.dev> <476975.patch.457ef782e0fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476975#discussion_r2659999821
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drawsvg/default.nix b/pkgs/development/python-modules/drawsvg/default.nix
> @@ -1,23 +1,20 @@
> [...]
>    imageio-ffmpeg,
> +  imageio,
> +  numpy,
>    pwkit,
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {

now you can also apply `finalAttrs` as https://github.com/NixOS/nixpkgs/pull/271387 was merged!
