From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 3.1.1-unstable-2025-09-12 -> 3.3.0
Date: Sat, 11 Apr 2026 16:59:10 +0000
Message-ID: <508296.rc3068306579@nixpkgs.nixlore.dev>
In-Reply-To: <508296.patch.065c5280d70a@nixpkgs.nixlore.dev>
References: <508296@nixpkgs.nixlore.dev> <508296.patch.065c5280d70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508296#discussion_r3068306579
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -12,24 +12,26 @@
> [...]
> +    hash = "sha256-uT4HfPCpOMZa0/hWQenoFJo1DjjaqdW1SNI5alhBKIM=";
>    };
>  
> -  passthru.tests = {
> -    dashy = nixosTests.dashy;
> +  passthru = {
> +    tests.dashy = nixosTests.dashy;
> +    updateScript = nix-update-script { };

Have you verified that the update script functions on this package? Just want to double check.
