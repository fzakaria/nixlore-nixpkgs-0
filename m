From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.pandoc: build with -f+embed_data_files
Date: Thu, 02 Apr 2026 12:14:58 +0000
Message-ID: <505790.c4177389119@nixpkgs.nixlore.dev>
In-Reply-To: <505790@nixpkgs.nixlore.dev>
References: <505790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505790#issuecomment-4177389119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine at a glace. We probably can set `enableSeparateDataOutput = false` to avoid unused data in runtime dependencies.

Good idea, done. Still unnecessarily installed data files unfortunately, but not much you can do.



> Edit: Shouldn't it rather go into configuration-common.nix?

No, the initial descriptions don't really correspond to how these files are used nowadays, we should probably fix that.
