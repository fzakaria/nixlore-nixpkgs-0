From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Sat, 25 Jul 2026 21:45:56 +0000
Message-ID: <543307.rc3651108379@nixpkgs.nixlore.dev>
In-Reply-To: <543307.r4780260429@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.r4780260429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3651108379
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cmake,
> +  packaging,
> +  pillow,
> +  numpy,
> +  py3exiv2,
> +}:
> +
> +buildPythonPackage rec {

Please use `finalAttrs` instead of rec.
