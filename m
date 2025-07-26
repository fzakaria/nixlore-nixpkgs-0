From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/rl-2511: Distinguish core incompatibilities
Date: Sat, 26 Jul 2025 03:08:41 +0000
Message-ID: <428332.rc2232406416@nixpkgs.nixlore.dev>
In-Reply-To: <428332.patch.f806321460fe@nixpkgs.nixlore.dev>
References: <428332@nixpkgs.nixlore.dev> <428332.patch.f806321460fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428332#discussion_r2232406416
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -78,10 +78,17 @@
> [...]
> 
> +Incompatibilities in modules:
> +
> +
> +
> +
> +
>  - The `no-broken-symlink` build hook now also fails builds whose output derivation contains links to $TMPDIR (typically /build, which contains the build directory).

I like this "modules" breakdown, but note that the very first item has nothing to do with modules.
