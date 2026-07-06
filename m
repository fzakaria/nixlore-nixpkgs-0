From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aver: init at 0.26.0
Date: Mon, 06 Jul 2026 19:11:26 +0000
Message-ID: <539018.rc3531451791@nixpkgs.nixlore.dev>
In-Reply-To: <539018.patch.50dc03bd1285@nixpkgs.nixlore.dev>
References: <539018@nixpkgs.nixlore.dev> <539018.patch.50dc03bd1285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539018#discussion_r3531451791
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  lld,
> +  nix-update-script,

```suggestion
  nix-update-script,
  versionCheckHook,
```
