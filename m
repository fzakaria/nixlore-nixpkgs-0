From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 3.1.1-unstable-2025-09-12 -> 3.3.0
Date: Mon, 13 Apr 2026 00:11:28 +0000
Message-ID: <508296.rc3070380560@nixpkgs.nixlore.dev>
In-Reply-To: <508296.rc3068306579@nixpkgs.nixlore.dev>
References: <508296@nixpkgs.nixlore.dev> <508296.rc3068306579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508296#discussion_r3070380560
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

Sounds good, just checking!
