From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add libsecretSupport wrapper option
Date: Sat, 17 Oct 2026 22:48:41 +0000
Message-ID: <569714.rc4304841718@nixpkgs.nixlore.dev>
In-Reply-To: <569714.rc4303783783@nixpkgs.nixlore.dev>
References: <569714@nixpkgs.nixlore.dev> <569714.rc4303783783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569714#discussion_r4304841718
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -104,6 +105,9 @@ let
>        withJACK = browser.withJACK or false;
>        # PCSC-Lite daemon (services.pcscd) also must be enabled for firefox to access smartcards
>        withPCSC = cfg.smartcardSupport or false;
> +      # Loading libsecret selects Secret Service without checking for a provider
> +      # or migrating existing OS key-store secrets from the profile's NSS store.
> +      withLibsecret = cfg.libsecretSupport or false;

sure, done
