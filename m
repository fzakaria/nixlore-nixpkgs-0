From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] opencode: ensure libstdc++.so.6 is available to subprocesses
Date: Mon, 11 Aug 2025 11:12:50 +0000
Message-ID: <432727.rc2266378256@nixpkgs.nixlore.dev>
In-Reply-To: <432727.patch.8357874858e0@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev> <432727.patch.8357874858e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727#discussion_r2266378256
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,9 +1,11 @@
>  {
>    lib,
> +  stdenv,
>    stdenvNoCC,
>    buildGoModule,
>    bun,
>    fetchFromGitHub,
> +  makeWrapper,

Please use makeBinaryWrapper. See https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172669807.

```suggestion
  makeBinaryWrapper,
```
