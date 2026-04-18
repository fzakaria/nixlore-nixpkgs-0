From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init of AnkiPA addon for Anki as nixpkg + added self as maintainer.
Date: Sat, 18 Apr 2026 15:12:46 +0000
Message-ID: <510985.rc3105381321@nixpkgs.nixlore.dev>
In-Reply-To: <510985.rc3105026115@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev> <510985.rc3105026115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985#discussion_r3105381321
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/ankipa/default.nix b/pkgs/by-name/an/anki/addons/ankipa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  patches = [ ./remove-new-languages-check.patch ];
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = ''
> +      Lets you record your own pronounciation of a word or phrase and get it rated by Azure Pronounciation Assessment.
> +    '';
> +    homepage = "https://github.com/warleysr/ankipa";
> +    license = lib.licenses.gpl3Plus;

It's distributed on [AnkiWeb](https://ankiweb.net/shared/info/86363097). Following the terms of Anki Web, it can be assumed to be AGPL3:

> As add-ons extend the computer version, they must be licensed under the AGPL3 or a compatible license. If you do not explicitly state a license, it will be assumed to be AGPL3.

https://ankiweb.net/account/terms
