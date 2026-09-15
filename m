From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Tue, 15 Sep 2026 15:01:36 +0000
Message-ID: <563175.rc4017065269@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4006306619@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4006306619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4017065269
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -157,6 +164,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
>              linkEmacsPackage $pkg
>            done
>  
> +          substitute ${fontconfigFile} $out/etc/fonts/fonts.conf \

Removed it
