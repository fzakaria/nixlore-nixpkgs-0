From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghci-dap: unbreak
Date: Sun, 26 Oct 2025 18:51:43 +0000
Message-ID: <455973.c3448783660@nixpkgs.nixlore.dev>
In-Reply-To: <455973@nixpkgs.nixlore.dev>
References: <455973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455973#issuecomment-3448783660
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hackage-packages.nix is an auto-generated file. you can't update version simply like that, they will be lost on the next run of the script. I didn't check, but this new version should either be on staging already or currently on the `haskell-updates` branch.
