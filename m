From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 14:29:49 +0000
Message-ID: <563175.rc4006222163@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5198920377@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5198920377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006222163
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -18,9 +20,11 @@ in
>  runCommand "test-emacs-withPackages-wrapper"
>    {
>      nativeBuildInputs = [
> +      fontconfig
>        (emacs.pkgs.withPackages (epkgs: [
>          epkgs.dash
>          epkgs.flx-ido
> +        jetbrains-mono

This font is 12 MiB.  Can we use a font with a smaller size?
