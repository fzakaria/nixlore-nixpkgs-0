From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.34.0
Date: Sun, 10 May 2026 18:33:54 +0000
Message-ID: <513849.rc3215318790@nixpkgs.nixlore.dev>
In-Reply-To: <513849.rc3214307648@nixpkgs.nixlore.dev>
References: <513849@nixpkgs.nixlore.dev> <513849.rc3214307648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849#discussion_r3215318790
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    ];
> +
> +    pnpmDeps =
> +      (fetchPnpmDeps {
> +        inherit (finalAttrs) pname version src;
> +        sourceRoot = "${finalAttrs.src.name}/ui";
> +        fetcherVersion = 3;
> +        hash = "sha256-K7PPrv7ZkcoZCS1IqCIqeBgac0vlZNaBztXS2vJ0vAk=";

oups should be fixed now, I also made changes to the update script to automatically update the pnpm hash as well
