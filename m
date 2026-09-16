From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub2api: init at 0.2.5
Date: Wed, 16 Sep 2026 07:29:22 +0000
Message-ID: <558711.rc4023528883@nixpkgs.nixlore.dev>
In-Reply-To: <558711.rc4023007236@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev> <558711.rc4023007236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711#discussion_r4023528883
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub2api/package.nix b/pkgs/by-name/su/sub2api/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (frontendAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      pnpm = pnpm_10;

Done — added `let pnpm' = pnpm_10;` at the top of the file, and both the fetcher and `nativeBuildInputs` now reference it.
