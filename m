From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: fix linux build, 0.1-10413 -> 0.1-10693
Date: Sat, 07 Mar 2026 16:42:39 +0000
Message-ID: <490411.c4016884837@nixpkgs.nixlore.dev>
In-Reply-To: <490411@nixpkgs.nixlore.dev>
References: <490411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490411#issuecomment-4016884837
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ImUrX for the heads-up on the upstream commit, and @jchv for the thorough legal breakdown — really appreciate you both taking the time.

After reading through jchv's analysis, I agree it's not worth navigating this minefield. The upstream developer has made their stance clear, and no matter which workaround we pick (patching, swapping the cmake file, tricking the build environment), there's always some degree of legal grey area hanging over it. Life's too short for a PS1 emulator to become a legal liability for nixpkgs.

I'm going to close this PR and step down as maintainer for `duckstation`. For anyone who still wants to use it, it works fine as an AppImage — you can run it via `steam-run appimage-run <path-to-appimage>`.
