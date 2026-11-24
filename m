From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Tue, 24 Nov 2026 01:46:12 +0000
Message-ID: <584346.rc4674452635@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4669339376@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4669339376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4674452635
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> +        inherit (hyphen) src version meta;
> +        installPhase = ''
> +          runHook preInstall
> +          make install-hyphDATA
> +          runHook postInstall
> +        '';
> +      }
> +      // {

That was careless of me. Added `hyphen.meta`.
