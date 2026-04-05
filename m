From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Sun, 05 Apr 2026 16:42:55 +0000
Message-ID: <498876.rc3037078800@nixpkgs.nixlore.dev>
In-Reply-To: <498876.patch.eb8c520d4685@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev> <498876.patch.eb8c520d4685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#discussion_r3037078800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
> @@ -1,26 +1,37 @@
> [...]
>    installShellFiles,
> +  makeBinaryWrapper,
>    versionCheckHook,
>    writableTmpDirAsHomeHook,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo126Module (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
that is the default now
