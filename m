From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oguri: drop
Date: Tue, 05 May 2026 04:39:48 +0000
Message-ID: <516495.rc3186062653@nixpkgs.nixlore.dev>
In-Reply-To: <516495.rc3184934476@nixpkgs.nixlore.dev>
References: <516495@nixpkgs.nixlore.dev> <516495.rc3184934476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516495#discussion_r3186062653
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1540,6 +1540,7 @@ mapAliases {
>    obb = throw "obb has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
>    obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
>    oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
> +  oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived"; # Added 2026-05-04

Thanks, I will apply those.
