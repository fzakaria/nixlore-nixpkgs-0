From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dli: init at 0-unstable-2025-09-06
Date: Sat, 06 Sep 2025 13:24:54 +0000
Message-ID: <440652.rc2327390431@nixpkgs.nixlore.dev>
In-Reply-To: <440652.patch.a784a11d3ab7@nixpkgs.nixlore.dev>
References: <440652@nixpkgs.nixlore.dev> <440652.patch.a784a11d3ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440652#discussion_r2327390431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dli/package.nix b/pkgs/by-name/dl/dli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "dli";
> +  version = "0.0.0-unstable-2025-09-06";

```suggestion
  version = "0-unstable-2025-09-06";
```
