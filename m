From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.17.0-unstable-2025-11-19 -> 0.19.1 (migrating from yarn to pnpm)
Date: Fri, 25 Sep 2026 13:22:39 +0000
Message-ID: <550608.rc4104914196@nixpkgs.nixlore.dev>
In-Reply-To: <550608.patch.c5494648d9a8@nixpkgs.nixlore.dev>
References: <550608@nixpkgs.nixlore.dev> <550608.patch.c5494648d9a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550608#discussion_r4104914196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -2,180 +2,146 @@
> [...]
> -    fixup-yarn-lock
> -    makeShellWrapper
> -    yarnBuildHook
> +    pnpmConfigHook
> +    makeWrapper
>      (python3.withPackages (ps: with ps; [ packaging ]))
>      pkg-config
> +    electron

```suggestion
```
