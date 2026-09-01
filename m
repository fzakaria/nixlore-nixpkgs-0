From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secretspec: 0.19.1 -> 0.20.0
Date: Tue, 01 Sep 2026 16:42:01 +0000
Message-ID: <558838.rc3906315557@nixpkgs.nixlore.dev>
In-Reply-To: <558838.patch.f30aa4769a8d@nixpkgs.nixlore.dev>
References: <558838@nixpkgs.nixlore.dev> <558838.patch.f30aa4769a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558838#discussion_r3906315557
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
> @@ -4,41 +4,44 @@
> [...]
>    nativeCheckInputs = [
> +    gitMinimal
>      jq
>      sops
>    ];
>  
>    preCheck = ''
>      export HOME="$TMPDIR"

Nit: use `writableTmpDirAsHomeHook` at the next bump.
