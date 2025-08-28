From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: 1.3.2 -> 1.3.3
Date: Thu, 28 Aug 2025 16:51:15 +0000
Message-ID: <437849.rc2307990024@nixpkgs.nixlore.dev>
In-Reply-To: <437849.patch.101dda374a40@nixpkgs.nixlore.dev>
References: <437849@nixpkgs.nixlore.dev> <437849.patch.101dda374a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437849#discussion_r2307990024
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
> @@ -1,31 +1,33 @@
> [...]
> -  fetchFromGitHub,
>    lib,
> -  libusb1,
> -  pkg-config,
>    stdenv,
> +  fetchFromGitHub,
> +  pkg-config,
> +  libusb1,

Why were they moved? They were ordered alphabetically. Please restore that.
