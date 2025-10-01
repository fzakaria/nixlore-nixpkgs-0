From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Wed, 01 Oct 2025 00:38:28 +0000
Message-ID: <431371.rc2393150750@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393150750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    libglvnd
> +    udev
> +    libuuid
> +    libappindicator-gtk3
> +    libdbusmenu-gtk3
> +    gtk2-x11
> +    gnome2.gtkglext
> +    openssl_1_1

gnome2 is outdated software and openssl_1_1 is insecure. I'm not sure if this is affected by https://github.com/NixOS/nixpkgs/blob/7a011a37912f5c81f8414008db565b746ccfb8e3/pkgs/README.md?plain=1#L55
