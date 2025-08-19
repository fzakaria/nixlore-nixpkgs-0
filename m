From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Tue, 19 Aug 2025 20:05:05 +0000
Message-ID: <435067.rc2286213720@nixpkgs.nixlore.dev>
In-Reply-To: <435067.patch.5ebd24de1aab@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev> <435067.patch.5ebd24de1aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#discussion_r2286213720
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
> @@ -23,7 +23,7 @@
>    qtlocation,
>    qtsvg,
>    qttools,
> -  qtwebengine,

:+1: from my side

The impact should be rather small. According to subsurface's [CMakeLists.txt](https://github.com/subsurface/subsurface/blob/master/CMakeLists.txt#L283), this should only disable the internal manual and printing support.

We can re-enable `qtwebengine` once subsurface builds with [recent Qt 6 versions.](https://github.com/subsurface/subsurface/issues/4576)
