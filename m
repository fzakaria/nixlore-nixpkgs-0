From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 11:08:19 +0000
Message-ID: <575839.rc4313095074@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4313095074
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  makeBinaryWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  nix-update-script,
> +  versionCheckHook,
> +  # Name nixpkgs' Bun instead of letting magpie download one. The download
> +  # is a glibc build, which cannot start on NixOS.
> +  withBun ? true,

Have you tested if the package work with !withBun?
