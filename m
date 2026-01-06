From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: Make getopt available in PATH in wrapper
Date: Tue, 06 Jan 2026 12:12:11 +0000
Message-ID: <477217.rc2664727179@nixpkgs.nixlore.dev>
In-Reply-To: <477217.patch.f6fdce76a9ff@nixpkgs.nixlore.dev>
References: <477217@nixpkgs.nixlore.dev> <477217.patch.f6fdce76a9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477217#discussion_r2664727179
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>        age
>        coreutils
>        findutils
> +      getopt

Not sure if this is the one the program wants. It's written by another person and not the one shipped with util-linux.
