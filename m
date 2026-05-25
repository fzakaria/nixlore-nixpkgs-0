From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 08:37:59 +0000
Message-ID: <512046.rc3297018186@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.a9029e9ba5fc@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.a9029e9ba5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3297018186
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkwhale/frontend.nix b/pkgs/by-name/fu/funkwhale/frontend.nix
> @@ -0,0 +1,73 @@
> [...]
> +    # Remove patches after upstream updates to Yarn 4.14
> +    # see `packageManager` field in package.json
> +    # https://dev.funkwhale.audio/funkwhale/funkwhale/-/blob/develop/front/package.json?ref_type=heads#L139
> +    ./yarn-4.14-support.patch
> +
> +    # when singing up the ui errors with a length not found in the console
> +    ./signup-bug.patch
> +  ];

Would be nice if these patches were submitted upstream, especially since they look simple enough to be quickly reviewed and merged.
