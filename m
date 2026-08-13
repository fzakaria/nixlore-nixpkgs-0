From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iso4217parse: init at 0.6.2
Date: Thu, 13 Aug 2026 14:33:42 +0000
Message-ID: <551922.rc3776276873@nixpkgs.nixlore.dev>
In-Reply-To: <551922.rc3769875779@nixpkgs.nixlore.dev>
References: <551922@nixpkgs.nixlore.dev> <551922.rc3769875779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551922#discussion_r3776276873
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  patches = [
> +    # Switch to poetry-core, https://github.com/tammoippen/iso4217parse/pull/20
> +    (fetchpatch {
> +      name = "use-poetry-core.patch";
> +      url = "https://github.com/tammoippen/iso4217parse/commit/16fcf2b986f3e6a56152a94e8079aebe626f4fcb.patch";
> +      hash = "sha256-7Mf1RmTGQ9HBlFR4y/B87OC1plDDjKMK90ueJrSzgDg=";
> +    })
> +  ];

done
