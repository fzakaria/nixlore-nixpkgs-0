From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.34.0
Date: Fri, 19 Jun 2026 14:51:04 +0000
Message-ID: <513849.rc3443200974@nixpkgs.nixlore.dev>
In-Reply-To: <513849.rc3442817388@nixpkgs.nixlore.dev>
References: <513849@nixpkgs.nixlore.dev> <513849.rc3442817388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849#discussion_r3443200974
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      pnpmConfigHook
> +    ];
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      pnpm = pnpm_10;
> +      sourceRoot = "${finalAttrs.src.name}/ui";
> +      fetcherVersion = 3;

Updated as well, thanks!
