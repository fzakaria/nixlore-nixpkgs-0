From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Tue, 19 Aug 2025 20:07:44 +0000
Message-ID: <435067.rc2286218692@nixpkgs.nixlore.dev>
In-Reply-To: <435067.rc2286213720@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev> <435067.rc2286213720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#discussion_r2286218692
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
> @@ -23,7 +23,7 @@
>    qtlocation,
>    qtsvg,
>    qttools,
> -  qtwebengine,

on the version we have, qtwebengine is not used *at all*
