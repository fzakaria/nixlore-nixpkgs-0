From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 21:53:24 +0000
Message-ID: <543008.rc3606376285@nixpkgs.nixlore.dev>
In-Reply-To: <543008.rc3605157379@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.rc3605157379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3606376285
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

Version 1.0.0 released! https://github.com/samestep/npc/releases/tag/v1.0.0

This also means this PR can get rid of the code to set `NPC_REV` since that environment variable doesn't exist anymore.
