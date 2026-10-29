From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomqs: init at 2.1.3
Date: Thu, 29 Oct 2026 10:55:46 +0000
Message-ID: <498215.rc4411468373@nixpkgs.nixlore.dev>
In-Reply-To: <498215.patch.58a6bdf9abd7@nixpkgs.nixlore.dev>
References: <498215@nixpkgs.nixlore.dev> <498215.patch.58a6bdf9abd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498215#discussion_r4411468373
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbomqs/package.nix b/pkgs/by-name/sb/sbomqs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "sbomqs";
> +  version = "2.0.4";

Newest version is `v2.1.3` now
