From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Tue, 15 Sep 2026 15:59:29 +0000
Message-ID: <563175.rc4017641348@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4006222163@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4006222163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4017641348
X-GitHub-Login: HeitorAugustoLN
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

Switched to Hack, since its a more well known font, its size is 1.3mb
