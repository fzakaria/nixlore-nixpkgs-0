From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 15:41:42 +0000
Message-ID: <563175.rc4006890356@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4006333860@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4006333860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006890356
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -41,6 +42,9 @@ let
>    inherit (self) emacs;
>    withNativeCompilation = emacs.withNativeCompilation or false;
>    withTreeSitter = emacs.withTreeSitter or false;
> +  fontconfigFile = makeFontsConf {

Emacs on darwin does not use fontconfig, but it should be unaffected
