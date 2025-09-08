From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Mon, 08 Sep 2025 21:09:00 +0000
Message-ID: <435249.rc2331389344@nixpkgs.nixlore.dev>
In-Reply-To: <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2331389344
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -1,42 +1,40 @@
> [...]
> +  ];
>  
>    nativeBuildInputs = [
>      pkgconf
> -  ]
> -  ++ lib.optionals (!embedSamurai) [ samurai ]
> -  ++ lib.optionals buildDocs [
>      (python3.withPackages (ps: [ ps.pyyaml ]))

muon is known for its minimal dependencies. Can we make `muonStandalone` independent of Python like before?
