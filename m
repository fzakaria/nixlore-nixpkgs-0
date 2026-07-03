From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.swi-tools: init at 1.6
Date: Fri, 03 Jul 2026 12:03:12 +0000
Message-ID: <537727.rc3519716246@nixpkgs.nixlore.dev>
In-Reply-To: <537727.rc3519644024@nixpkgs.nixlore.dev>
References: <537727@nixpkgs.nixlore.dev> <537727.rc3519644024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537727#discussion_r3519716246
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swi-tools/default.nix b/pkgs/development/python-modules/swi-tools/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    typer
> +    zip
> +  ];
> +
> +  # verify.py uses importlib.resources.files(__name__) but __name__ is
> +  # "switools.verify" (a module, not a package).  The cert lives in the
> +  # "switools" package directory, so we need to reference that instead.
> +  postPatch = ''

Thank you very much! Applied now.
