From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: 0.7.4 -> 0.7.7
Date: Mon, 07 Dec 2026 21:44:32 +0000
Message-ID: <593621.rc4832486615@nixpkgs.nixlore.dev>
In-Reply-To: <593621.patch.400808faddd6@nixpkgs.nixlore.dev>
References: <593621@nixpkgs.nixlore.dev> <593621.patch.400808faddd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593621#discussion_r4832486615
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207214432.LAZfZSqqPnl9RMJMOmH4FU0tsFRD-d-47HBRcaHUGJE@z>

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
> @@ -108,6 +109,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
>      # Unpackaged. Only provides the optional `nccl.ep` backend of `flashinfer.moe_ep`, which is
>      # probed at runtime.
>      "nccl-extensions"
> +
> +    # Only imported on Windows (`_flashinfer_filelock.py`)
> +    "portalocker"

i don't use windows, so no way to validate this wiht my approval
