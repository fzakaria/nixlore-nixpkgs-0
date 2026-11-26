From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-annex: fix source hash
Date: Thu, 26 Nov 2026 10:13:58 +0000
Message-ID: <593513.c7189085523@nixpkgs.nixlore.dev>
In-Reply-To: <593513@nixpkgs.nixlore.dev>
References: <593513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593513#issuecomment-7189085523
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a full `nixpkgs-review` isn't feasible because the latest GHC on `haskell-updates` hasn't built yet. But `nix-build --no-out-link -A haskellPackages.git-annex.src` now builds again, so if there are no new compile errors introduced in the `git-annex` bump, it should work.
