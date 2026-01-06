From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: Make getopt available in PATH in wrapper
Date: Tue, 06 Jan 2026 14:49:56 +0000
Message-ID: <477217.rc2665186604@nixpkgs.nixlore.dev>
In-Reply-To: <477217.rc2664727179@nixpkgs.nixlore.dev>
References: <477217@nixpkgs.nixlore.dev> <477217.rc2664727179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477217#discussion_r2665186604
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>        age
>        coreutils
>        findutils
> +      getopt

I thought this was reasonable after peeking at what is being done for `pass` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pass/default.nix) but I admit I don't know enough about packaging for nix to know how to do it properly.

If you have the capacity to make a PR that tackles this properly I would appreciate it a lot!
