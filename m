From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix prelude builtins warnings
Date: Fri, 08 May 2026 16:20:59 +0000
Message-ID: <512909.rc3209936600@nixpkgs.nixlore.dev>
In-Reply-To: <512909.patch.aa81034c8afc@nixpkgs.nixlore.dev>
References: <512909@nixpkgs.nixlore.dev> <512909.patch.aa81034c8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512909#discussion_r3209936600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -12,7 +12,7 @@ let
>      split
>      trace
>      typeOf
> -    fetchGit
> +

```suggestion
```
