From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sat, 22 Nov 2025 19:21:04 +0000
Message-ID: <444693.c3566983920@nixpkgs.nixlore.dev>
In-Reply-To: <444693@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#issuecomment-3566983920
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, my gpu, a Radeon 680M (it's a laptop card), is not supported by RADV (so far). Are there maybe instructions to get the amdvlk driver/module into a current nixos-unstable (or 25.11) system? Or could we re-add the module as "deprecated"/"broken", with the intention of it not being usable unless the user explicitly opts-in with `--allow-broken` (not 100% sure what the correct names here are, please let me know if it's not clear what I'm referring to)?

My GPU was working fine before this was removed, so it would be nice to have it back. Thanks!
