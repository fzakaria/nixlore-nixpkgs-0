From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: Make getopt available in PATH in wrapper
Date: Tue, 06 Jan 2026 14:37:16 +0000
Message-ID: <477217.rc2665140924@nixpkgs.nixlore.dev>
In-Reply-To: <477217.rc2664727179@nixpkgs.nixlore.dev>
References: <477217@nixpkgs.nixlore.dev> <477217.rc2664727179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477217#discussion_r2665140924
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>        age
>        coreutils
>        findutils
> +      getopt

Well, if they are compatible, the `getopt` is much, much smaller than `util-linux`. Doesn't matter for NixOS users, but probably beneficial for user of nix on top of other distro.
