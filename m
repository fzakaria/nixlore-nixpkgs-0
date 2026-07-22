From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draft: init at 0.17.15
Date: Wed, 22 Jul 2026 16:20:34 +0000
Message-ID: <544452.rc3631924961@nixpkgs.nixlore.dev>
In-Reply-To: <544452.patch.283c8a0e50c3@nixpkgs.nixlore.dev>
References: <544452@nixpkgs.nixlore.dev> <544452.patch.283c8a0e50c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544452#discussion_r3631924961
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draft/package.nix b/pkgs/by-name/dr/draft/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  nix-update-script,

```suggestion
  nix-update-script,
  draft,
  buildPackages
```
