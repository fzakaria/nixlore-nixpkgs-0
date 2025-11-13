From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: 25.06 -> 25.10, cleanup
Date: Thu, 13 Nov 2025 15:53:06 +0000
Message-ID: <458315.rc2524006909@nixpkgs.nixlore.dev>
In-Reply-To: <458315.patch.0a019aa16f5f@nixpkgs.nixlore.dev>
References: <458315@nixpkgs.nixlore.dev> <458315.patch.0a019aa16f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458315#discussion_r2524006909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -3,130 +3,137 @@
> [...]
> +    ]
> +    ++ lib.optional withRdma rdma-core.dev
> +    ++ lib.optionals withAfXdp [
> +      libelf
> +      libbpf
> +      xdp-tools
> +      zlib.dev
> +    ];

Are the dev outputs not automatically chosen?
