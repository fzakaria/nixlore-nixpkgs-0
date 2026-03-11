From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Wed, 11 Mar 2026 04:41:02 +0000
Message-ID: <490318.rc2915848887@nixpkgs.nixlore.dev>
In-Reply-To: <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2915848887
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -44,8 +49,10 @@ qtModule {
>      wayland
>      libxrandr
>      libva
> +    libsysprof-capture

What in qtmultimedia would use libsysprof-capture at build time?
