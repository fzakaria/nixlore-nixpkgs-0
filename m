From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fumis: init at 0.4.0
Date: Sun, 10 May 2026 13:47:47 +0000
Message-ID: <518583.rc3214941126@nixpkgs.nixlore.dev>
In-Reply-To: <518583.patch.1c5fd5e0f579@nixpkgs.nixlore.dev>
References: <518583@nixpkgs.nixlore.dev> <518583.patch.1c5fd5e0f579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518583#discussion_r3214941126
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

https://github.com/frenck/python-fumis/blob/main/pyproject.toml#L43-L44

define optional-dependenices and concat them to nativeCheckInputs.
