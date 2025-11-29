From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusthound-ce: init at 2.4.4
Date: Sat, 29 Nov 2025 15:37:28 +0000
Message-ID: <465538.rc2573066304@nixpkgs.nixlore.dev>
In-Reply-To: <465538.patch.dee210fef9fb@nixpkgs.nixlore.dev>
References: <465538@nixpkgs.nixlore.dev> <465538.patch.dee210fef9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465538#discussion_r2573066304
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusthound-ce/package.nix b/pkgs/by-name/ru/rusthound-ce/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  libkrb5,
> +  lib,
> +  pkg-config,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "rusthound-ce";
> +  version = "2.4.4-unstable-2025-11-18";

```suggestion
  version = "2.4.4";
```
