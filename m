From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wacli: init at 0.20.0
Date: Wed, 20 May 2026 04:29:49 +0000
Message-ID: <496066.rc3271221869@nixpkgs.nixlore.dev>
In-Reply-To: <496066.rc3142873178@nixpkgs.nixlore.dev>
References: <496066@nixpkgs.nixlore.dev> <496066.rc3142873178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496066#discussion_r3271221869
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wacli/package.nix b/pkgs/by-name/wa/wacli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "wacli";
> +  version = "0.2.0";

Updated to 0.6.0.
