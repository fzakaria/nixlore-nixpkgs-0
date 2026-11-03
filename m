From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.vacuum-map-parser-{dreame,ijai,roidmi,viomi}: init
Date: Tue, 03 Nov 2026 12:45:43 +0000
Message-ID: <576102.rc4454808274@nixpkgs.nixlore.dev>
In-Reply-To: <576102.patch.66f28424bfb7@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev> <576102.patch.66f28424bfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102#discussion_r4454808274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "maksp86";
> +    repo = "Python-package-vacuum-map-parser-ijai";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SF5v4QlOHV4JSZgawW6XW08wQWXPCeP1oXwlKrHhkKs=";
> +  };
> +
> +  postPatch = ''

and same
