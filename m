From: "FrdrCkII" <FrdrCkII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sat, 05 Dec 2026 00:44:35 +0000
Message-ID: <594593.c7428585268@nixpkgs.nixlore.dev>
In-Reply-To: <594593@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#issuecomment-7428585268
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: While preparing this PR, I noticed that nix-update now supports pnpmDeps (and cargoHash), so I added a `passthru.updateScript` to `sjmcl-unwrapped` and bumped the initial version to 1.5.0 (latest upstream version). After merging, r-ryantm should be able to keep this package automatically updated.

Changes since your review:
- Added `passthru.updateScript = nix-update-script { };`
- Update package 1.4.1 -> 1.5.0

@Moraxyc, could you take a quick look at the latest commit? CI is green.
Thanks!
