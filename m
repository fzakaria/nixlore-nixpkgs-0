From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.haskellPackages.ghc: 9.4 -> 9.12
Date: Sun, 14 Dec 2025 12:59:43 +0000
Message-ID: <467571.c3650943328@nixpkgs.nixlore.dev>
In-Reply-To: <467571@nixpkgs.nixlore.dev>
References: <467571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467571#issuecomment-3650943328
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I removed some redundancy from release-haskell.nix. We already tested `pkgsStatic.haskellPackages`, so we already tested the new 9.12 path. I don't think we need to test 9.10 for static anymore, but I didn't feel like removing 9.4, yet.

I did add another commit to remove the static android-prebuilt thing, because it is not working as intended as mentioned in https://github.com/NixOS/nixpkgs/pull/445672.
