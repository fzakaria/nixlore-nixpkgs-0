From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: init at 2.20.61; sub-store-frontend: init at 2.15.85
Date: Sun, 21 Dec 2025 03:58:28 +0000
Message-ID: <472396.rc2637528204@nixpkgs.nixlore.dev>
In-Reply-To: <472396.patch.d30f406254bc@nixpkgs.nixlore.dev>
References: <472396@nixpkgs.nixlore.dev> <472396.patch.d30f406254bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472396#discussion_r2637528204
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      sourceRoot
> +      ;
> +    fetcherVersion = 3;

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pnpm-javascript-pnpm


```suggestion
    inherit pnpm;
    fetcherVersion = 3;
```
