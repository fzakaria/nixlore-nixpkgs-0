From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus-lts: 7.0.1 -> 7.0.2
Date: Mon, 19 Oct 2026 11:58:01 +0000
Message-ID: <574882.rc4313521302@nixpkgs.nixlore.dev>
In-Reply-To: <574882.patch.05a6d941b7fe@nixpkgs.nixlore.dev>
References: <574882@nixpkgs.nixlore.dev> <574882.patch.05a6d941b7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574882#discussion_r4313521302
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
> @@ -1,173 +1,8 @@
> [...]
> -      url = "https://github.com/lxc/incus/commit/f22d8a92dff8e4cf01260ab85405db754bcfc026.patch?full_index=1";
> -      hash = "sha256-LwQRWQzZewU0QjdaerKFJb4h99RKuTLBZ80PifJONkM=";
> -    })
> -  ];
> +  hash = "sha256-LYQ7PFYLjXGqztovhvfJ9XR7xpinPvMvKZgiqsAUvbc=";
> +  version = "7.0.2";
> +  vendorHash = "sha256-huplVEZrpV5jI2nXJcmtFeY5SPDBSYwoZ1EtvEUY5Q0=";
> +  patches = fetchpatch: [ ];

this could be dropped ?
