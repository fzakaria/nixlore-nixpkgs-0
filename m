From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcava: add myself to maintainers
Date: Mon, 20 Oct 2025 08:30:14 +0000
Message-ID: <453591.rc2444174402@nixpkgs.nixlore.dev>
In-Reply-To: <453591.rc2443511973@nixpkgs.nixlore.dev>
References: <453591@nixpkgs.nixlore.dev> <453591.rc2443511973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453591#discussion_r2444174402
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcava/package.nix b/pkgs/by-name/li/libcava/package.nix
> @@ -34,5 +35,6 @@ cava.overrideAttrs (old: rec {
>    meta = old.meta // {
>      homepage = "https://github.com/LukashonakV/cava";
>      description = "Fork of CAVA to build it as a shared library";
> +    maintainers = old.meta.maintainers ++ [ lib.maintainers.perchun ];

It is, but this fork uses almost identical build structure, and duplicating all the work to libcava and cava only creates more maintenance burden than it solves. Also, the maintainers of cava don't seem to mind being maintainers of libcava (as those are nearly identical from the packager's point of view)
