From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextvi: init at 2.1
Date: Mon, 03 Nov 2025 12:42:09 +0000
Message-ID: <457879.rc2486362635@nixpkgs.nixlore.dev>
In-Reply-To: <457879.patch.d8486c1e5242@nixpkgs.nixlore.dev>
References: <457879@nixpkgs.nixlore.dev> <457879.patch.d8486c1e5242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457879#discussion_r2486362635
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextvi/package.nix b/pkgs/by-name/ne/nextvi/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    sh ./cbuild.sh
> +    runHook postBuild

```suggestion
    runHook preBuild

    sh ./cbuild.sh

    runHook postBuild
```
