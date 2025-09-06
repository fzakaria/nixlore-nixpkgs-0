From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Sat, 06 Sep 2025 16:50:16 +0000
Message-ID: <439791.rc2327917437@nixpkgs.nixlore.dev>
In-Reply-To: <439791.patch.65a57fec2f23@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev> <439791.patch.65a57fec2f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#discussion_r2327917437
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -60,10 +71,27 @@ rec {
> [...]
> +        );
> +      }
> +    ];
> +  };
> +
> +in
> +
> +launcher.overrideAttrs (_oldAttrs: {

FIY: you can use just `overrideAttrs({ })` I think
