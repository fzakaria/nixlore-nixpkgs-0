From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-path-of-building: add X11 support
Date: Mon, 03 Nov 2025 20:45:54 +0000
Message-ID: <458236.rc2487808088@nixpkgs.nixlore.dev>
In-Reply-To: <458236.patch.c74efd2ba0ac@nixpkgs.nixlore.dev>
References: <458236@nixpkgs.nixlore.dev> <458236.patch.c74efd2ba0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458236#discussion_r2487808088
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
> @@ -12,9 +12,22 @@
>    zlib,
>    libxkbcommon,
>    vulkan-loader,
> +  x11Support ? true,

Whops. Was supposed to leave this off by default and wayland on.
