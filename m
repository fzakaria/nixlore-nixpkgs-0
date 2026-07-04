From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stamp: init at 0-unstable-2026-07-14
Date: Sat, 04 Jul 2026 12:26:39 +0000
Message-ID: <538354.rc3523193560@nixpkgs.nixlore.dev>
In-Reply-To: <538354.rc3523182906@nixpkgs.nixlore.dev>
References: <538354@nixpkgs.nixlore.dev> <538354.rc3523182906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538354#discussion_r3523193560
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  evolution-data-server-gtk4,
> +  gst_all_1,
> +  libportal-gtk4,
> +  libpsl,
> +  glib,
> +}:
> +
> +stdenv.mkDerivation rec {

That's a cool explanation, thank you!
