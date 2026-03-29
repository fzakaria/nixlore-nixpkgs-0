From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 12:28:34 +0000
Message-ID: <501366.rc3006150838@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006055458@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006055458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006150838
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      hash = "sha256-CQt/bjMgx9CQydRDUJ9ZWI9tAuibkFobFSPBXTY66Zo=";
> +    })
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)
> +    pnpm run package | cat || true

I agree it's not great. I check out the other packages in nixpkgs using forge and this was the best I came up with.
