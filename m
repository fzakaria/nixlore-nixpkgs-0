From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php81: remove
Date: Sat, 04 Oct 2025 07:59:13 +0000
Message-ID: <448348.rc2403840012@nixpkgs.nixlore.dev>
In-Reply-To: <448348.patch.2241dbad8ac4@nixpkgs.nixlore.dev>
References: <448348@nixpkgs.nixlore.dev> <448348.patch.2241dbad8ac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448348#discussion_r2403840012
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unit/package.nix b/pkgs/by-name/un/unit/package.nix
> @@ -8,9 +8,7 @@
>    withPython3 ? true,
>    python3,
>    ncurses,
> -  withPHP81 ? true,
> -  php81,
> -  withPHP82 ? false,
> +  withPHP82 ? true,

@Izorkin fyi. I only did the bare minimum to make it work without PHP 8.1.

If this only supports PHP 8.2, I'll drop the package next year. Please make sure that it supports all available PHP interpreters at some point.
