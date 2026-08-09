From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.22.0 -> 2.22.1; gogdl: 1.2.2 -> 1.3.0; legendary-gl: 0.20.34 -> 0.21.0; heroic-unwrapped.legendary: drop
Date: Sun, 09 Aug 2026 19:00:23 +0000
Message-ID: <550824.r4892279014@nixpkgs.nixlore.dev>
In-Reply-To: <550824@nixpkgs.nixlore.dev>
References: <550824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550824#pullrequestreview-4892279014
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fails to build on stable because of outdated uv-build, however EGS works fine on 2.22.1 even with the current legendary-heroic. I will make a backport PR to bump Electron version and avoid EOL.

New Proton-CachyOS variant crashes on start, but Proton-GE still works without issues.

Reviewed-by: Golbinex <Golbinex@users.noreply.github.com>
