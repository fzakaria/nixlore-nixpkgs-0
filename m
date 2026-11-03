From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.vacuum-map-parser-{dreame,ijai,roidmi,viomi}: init
Date: Tue, 03 Nov 2026 12:45:25 +0000
Message-ID: <576102.rc4454805240@nixpkgs.nixlore.dev>
In-Reply-To: <576102.patch.0dd18b693c1c@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev> <576102.patch.0dd18b693c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102#discussion_r4454805240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PiotrMachowski";
> +    repo = "Python-package-vacuum-map-parser-roidmi";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-E4DCvDQRrdueGnKbY3D+Oh/hvr8hcW5FZF3Of0Vbvs4=";
> +  };
> +
> +  postPatch = ''

same as above
