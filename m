From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: fix cross-compilation
Date: Sun, 03 Aug 2025 14:10:24 +0000
Message-ID: <429900.rc2249993482@nixpkgs.nixlore.dev>
In-Reply-To: <429900.patch.067bdc6b9d7a@nixpkgs.nixlore.dev>
References: <429900@nixpkgs.nixlore.dev> <429900.patch.067bdc6b9d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429900#discussion_r2249993482
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
> @@ -19,10 +19,10 @@
>    withUtils ? true,
>    withGUI ? true,
>    alsa-lib,
> -  qt5compat,
> -  qtbase,
>    libGLU,
> -  wrapQtAppsHook,
> +  qt6Packages,

What does qt5 -> qt6 have to do with fixing cross-compilation?
