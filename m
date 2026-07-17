From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 18:22:32 +0000
Message-ID: <543008.rc3605293195@nixpkgs.nixlore.dev>
In-Reply-To: <543008.rc3605157379@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.rc3605157379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605293195
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
> @@ -0,0 +1,32 @@
> +{ lib, rustPlatform, fetchFromGitHub, git, nix }:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "npc";
> +  version = "0-unstable-2026-07-11";

Sure! I've been using it for a while and it seems stable enough!
