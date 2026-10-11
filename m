From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comfy-kitchen: add rocm build support
Date: Sun, 11 Oct 2026 14:21:16 +0000
Message-ID: <562637.rc4241908279@nixpkgs.nixlore.dev>
In-Reply-To: <562637.patch.4af775e9d223@nixpkgs.nixlore.dev>
References: <562637@nixpkgs.nixlore.dev> <562637.patch.4af775e9d223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562637#discussion_r4241908279
X-GitHub-Login: caniko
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

Can we retrieve from the versioned source at runtime to avoid duplicating?
