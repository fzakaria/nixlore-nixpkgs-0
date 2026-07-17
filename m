From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 17:58:17 +0000
Message-ID: <543008.rc3605157379@nixpkgs.nixlore.dev>
In-Reply-To: <543008.patch.a4952026d240@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.patch.a4952026d240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605157379
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
> @@ -0,0 +1,32 @@
> +{ lib, rustPlatform, fetchFromGitHub, git, nix }:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "npc";
> +  version = "0-unstable-2026-07-11";

Should I go ahead and release version 1.0.0 of `npc` so that we don't have to have an ugly version number in here?
