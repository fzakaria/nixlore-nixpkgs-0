From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.54 -> 1.11.1
Date: Thu, 27 Aug 2026 13:08:47 +0000
Message-ID: <550174.rc3871989313@nixpkgs.nixlore.dev>
In-Reply-To: <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
References: <550174@nixpkgs.nixlore.dev> <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550174#discussion_r3871989313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
> @@ -29,30 +28,35 @@
> [...]
>      intltool
>      libtool
>      pkg-config
>      wrapGAppsHook3
>      python3Packages.jinja2
>      gobject-introspection
> +    wayland-scanner
> +    spdlog

isn't spdlog a library?
