From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Thu, 07 May 2026 10:55:31 +0000
Message-ID: <511999.rc3200882988@nixpkgs.nixlore.dev>
In-Reply-To: <511999.rc3198025355@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev> <511999.rc3198025355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#discussion_r3200882988
X-GitHub-Login: wegank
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

Could you perhaps elaborate? I'm not aware of a `NO_VENDOR` flag for `libz-ng-sys`...
