From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lenovo-legion: use unstable update script; build with qt6
Date: Fri, 17 Oct 2025 14:19:08 +0000
Message-ID: <452491.rc2440196828@nixpkgs.nixlore.dev>
In-Reply-To: <452491.rc2435632583@nixpkgs.nixlore.dev>
References: <452491@nixpkgs.nixlore.dev> <452491.rc2435632583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452491#discussion_r2440196828
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -4,12 +4,14 @@
> [...]
> +  qtbase,
>  }:
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "lenovo-legion-app";
> -  version = "0.0.21-unstable-2025-07-11";
> -  format = "setuptools";
> +  version = "0.0.20-unstable-2025-07-11";

How so? The [latest tag](https://github.com/johnfanv2/LenovoLegionLinux/tags) is `0.0.20`, and the commit date for [rev `f559df04cc0705b2b181dfd0404110a4d1d6e2a9`](https://github.com/johnfanv2/LenovoLegionLinux/commit/f559df04cc0705b2b181dfd0404110a4d1d6e2a9) is `2025-07-11`, which is the latest commit. So the version is `0.0.20-unstable-2025-07-11`.

This is as per the [versioning guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
