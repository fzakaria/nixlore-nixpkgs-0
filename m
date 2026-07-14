From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbenv: install the man page
Date: Tue, 14 Jul 2026 12:52:49 +0000
Message-ID: <541542.rc3579094634@nixpkgs.nixlore.dev>
In-Reply-To: <541542.rc3578387006@nixpkgs.nixlore.dev>
References: <541542@nixpkgs.nixlore.dev> <541542.rc3578387006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541542#discussion_r3579094634
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/bin
>      mv libexec $out
>      ln -s $out/libexec/rbenv $out/bin/rbenv
> +    mkdir -p $out/share/man/man1
> +    gzip -c share/man/man1/rbenv.1 >$out/share/man/man1/rbenv.1.gz

Thanks!  I've updated the PR with that change.
