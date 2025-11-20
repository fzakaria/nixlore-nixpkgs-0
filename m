From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: init at 1.7.0
Date: Thu, 20 Nov 2025 11:28:04 +0000
Message-ID: <462564.rc2545621262@nixpkgs.nixlore.dev>
In-Reply-To: <462564.rc2543862722@nixpkgs.nixlore.dev>
References: <462564@nixpkgs.nixlore.dev> <462564.rc2543862722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462564#discussion_r2545621262
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    pnpmDeps = pnpm_9.fetchDeps {
> +      inherit (finalAttrs')
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      fetcherVersion = 1;

Done @SuperSandro2000
