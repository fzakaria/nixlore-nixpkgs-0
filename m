From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: build from tarball; always enable man pages
Date: Wed, 27 Aug 2025 16:26:17 +0000
Message-ID: <437543.rc2304575340@nixpkgs.nixlore.dev>
In-Reply-To: <437543.patch.7cba1337e1f5@nixpkgs.nixlore.dev>
References: <437543@nixpkgs.nixlore.dev> <437543.patch.7cba1337e1f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437543#discussion_r2304575340
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -10,17 +10,17 @@
>    pkg-config,
>    stdenv,
>    versionCheckHook,
> -  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,

`git grep enableManpages` does not bring up any results related to this package, so it looks safe to remove again :+1:
