From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.vacuum-map-parser-{dreame,ijai,roidmi,viomi}: init
Date: Tue, 03 Nov 2026 12:45:52 +0000
Message-ID: <576102.rc4454809886@nixpkgs.nixlore.dev>
In-Reply-To: <576102.patch.00021e4fe04a@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev> <576102.patch.00021e4fe04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102#discussion_r4454809886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix b/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "PiotrMachowski";
> +    repo = "Python-package-vacuum-map-parser-dreame";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-7ZuyRK5KKlul+VycH6lQFRJVKCT4AUFXjeY+t4sHqtk=";
> +  };
> +
> +  postPatch = ''
> +    # Upstream doesn't set a version in the pyproject.toml file

and same
