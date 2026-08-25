From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umple: 1.37.0 -> 1.37.1, tweak update script
Date: Tue, 25 Aug 2026 22:53:27 +0000
Message-ID: <553747.c5417974313@nixpkgs.nixlore.dev>
In-Reply-To: <553747@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747#issuecomment-5417974313
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> umple-lsp is broken on hydra https://hydra.nixos.org/build/343429058

Yeah, I noticed that when running nixpkgs-review for this PR. I opened #553753 to fix the build

> darwin failure seems to be sandbox related?

I _think_ that's an issue with Gradle itself and how the daemon is handled? But I haven't investigated too much at the moment
