From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: use os.statx and stx_btime when available
Date: Sat, 26 Sep 2026 14:05:15 +0000
Message-ID: <547136.c5846897657@nixpkgs.nixlore.dev>
In-Reply-To: <547136@nixpkgs.nixlore.dev>
References: <547136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547136#issuecomment-5846897657
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got the issue that made using `nix-env --list-generations` fixed at `nix`: https://github.com/NixOS/nix/pull/16523.

I assume we will get this fixed in the next `nix` release. Once this is done and the new `nix` version becomes the default I can remove the `nix.get_generations()` and keep just `nix.get_generations_from_nix_env()` only.
