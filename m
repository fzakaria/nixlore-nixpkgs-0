From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Tue, 19 Aug 2025 21:58:50 +0000
Message-ID: <435067.rc2286425724@nixpkgs.nixlore.dev>
In-Reply-To: <435067.rc2286213720@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev> <435067.rc2286213720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#discussion_r2286425724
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

This commit is interesting :)

https://github.com/subsurface/subsurface/commit/643f4a5726926b86693b442e318f40cf28fee04a
