From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fumis: init at 0.4.0
Date: Sun, 10 May 2026 17:34:26 +0000
Message-ID: <518583.rc3215246556@nixpkgs.nixlore.dev>
In-Reply-To: <518583.rc3214941126@nixpkgs.nixlore.dev>
References: <518583@nixpkgs.nixlore.dev> <518583.rc3214941126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518583#discussion_r3215246556
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fumis/default.nix b/pkgs/development/python-modules/fumis/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "fumis" ];
> +
> +  disabledTestPaths = [
> +    # CLI tests require optional `cli` extras (typer, textual, rich).
> +    "tests/cli"
> +  ];

I really meant defining `optionial-dependencies.cli` and using `concatAttrValues`.
