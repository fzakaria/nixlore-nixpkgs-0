From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Tue, 16 Jun 2026 20:29:32 +0000
Message-ID: <530537.rc3423832260@nixpkgs.nixlore.dev>
In-Reply-To: <530537.patch.7306d692f3c4@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev> <530537.patch.7306d692f3c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#discussion_r3423832260
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mumble/package.nix b/pkgs/by-name/mu/mumble/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +      "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
> +    ]
> +  )
> +  ++ lib.optionals isOverlay [
> +    "-D server=OFF"
> +    "-D client=OFF"
> +    "-D overlay=ON"
> +  ];

Same
