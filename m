From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub2api: init at 0.2.5
Date: Wed, 16 Sep 2026 06:12:34 +0000
Message-ID: <558711.rc4023007236@nixpkgs.nixlore.dev>
In-Reply-To: <558711.patch.24931943dee4@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev> <558711.patch.24931943dee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711#discussion_r4023007236
X-GitHub-Login: Prince213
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

Consider just have a `let pnpm' = pnpm_10;` in the beginning, then use `pnpm'`.
