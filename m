From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-sync: Add package brave-sync to nixpkgs.
Date: Thu, 02 Oct 2025 17:58:18 +0000
Message-ID: <448018.rc2399630912@nixpkgs.nixlore.dev>
In-Reply-To: <448018.r3295764575@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev> <448018.r3295764575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018#discussion_r2399630912
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-sync/package.nix b/pkgs/by-name/go/go-sync/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "go-sync";
> +  version = "v0.1.19-259-g9aaf1352";

```suggestion
  version = "0.1.19-unstable-2025-09-30";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
