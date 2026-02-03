From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Tue, 03 Feb 2026 17:26:52 +0000
Message-ID: <484357.rc2760182677@nixpkgs.nixlore.dev>
In-Reply-To: <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev> <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#discussion_r2760182677
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    setuptools
> +    setuptools-scm
> +  ];
> +  pythonImportsCheck = [
> +    "clipman"
> +  ];
> +
> +  meta = with lib; {

It's not recommended to use `with lib;` here.
