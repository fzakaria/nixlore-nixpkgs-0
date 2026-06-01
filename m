From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: update leanPackages and lean4 4.29.0/1 -> 4.30.0
Date: Mon, 01 Jun 2026 16:05:21 +0000
Message-ID: <526718.rc3335518583@nixpkgs.nixlore.dev>
In-Reply-To: <526718.patch.a26b66330f6f@nixpkgs.nixlore.dev>
References: <526718@nixpkgs.nixlore.dev> <526718.patch.a26b66330f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526718#discussion_r3335518583
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
> @@ -1,26 +1,40 @@
>  {
>    lib,
> +  stdenv,

```suggestion
```
