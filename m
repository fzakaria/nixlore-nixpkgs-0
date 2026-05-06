From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Wed, 06 May 2026 23:01:12 +0000
Message-ID: <511999.rc3198025355@nixpkgs.nixlore.dev>
In-Reply-To: <511999.patch.cd1a5d74be88@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev> <511999.patch.cd1a5d74be88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#discussion_r3198025355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "aube";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-GiWg0f1LMGH0yEr97w2+p6CpC9zv4ZmP19gMsBlc+8w=";
> +  };
> +
> +  cargoHash = "sha256-0L8bPxICB816zjZ6k98gg9isHocbb2oSAtDi8o7rG3U=";
> +
> +  nativeBuildInputs = [ cmake ]; # libz-ng-sys

We should use nixpkgs' zlib instead of the vendored one.
