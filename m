From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: update leanPackages and lean4 4.29.0/1 -> 4.30.0
Date: Mon, 01 Jun 2026 15:58:05 +0000
Message-ID: <526718.rc3335475711@nixpkgs.nixlore.dev>
In-Reply-To: <526718.patch.a26b66330f6f@nixpkgs.nixlore.dev>
References: <526718@nixpkgs.nixlore.dev> <526718.patch.a26b66330f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526718#discussion_r3335475711
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -6,20 +6,21 @@
> [...]
> +  leangz,
>    makeWrapper,
>    pkg-config,
>    libuv,
>    enableMimalloc ? true,
>    perl,
>    testers,
> +  rustPlatform,

```suggestion
```
Seems to be a leftover.
