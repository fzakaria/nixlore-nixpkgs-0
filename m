From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comfy-kitchen: add rocm build support
Date: Sun, 11 Oct 2026 20:23:37 +0000
Message-ID: <562637.rc4243085217@nixpkgs.nixlore.dev>
In-Reply-To: <562637.rc4241908279@nixpkgs.nixlore.dev>
References: <562637@nixpkgs.nixlore.dev> <562637.rc4241908279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562637#discussion_r4243085217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
> @@ -4,16 +4,49 @@
> [...]
> +    "gfx1103"
> +    "gfx1150"
> +    "gfx1151"
> +    "gfx1152"
> +    "gfx1153"
> +    "gfx1200"
> +    "gfx1201"
> +  ];

> accept a new parameter: gpuTargets ?  torch.rocmPackages.clr.localGpuTargets or [ ]

yes

> rely on comfy-kitchen to build all arches when nothing is specified (which it does atm)

yes, too

> let the build fail for the user that sets and invalid value

Also fine for me
