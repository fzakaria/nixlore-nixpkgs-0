From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.gi-ostree: work around argv limit; add pkgConfigModules metadata to various packages (as a prerequisite)
Date: Sat, 10 Jan 2026 14:27:37 +0000
Message-ID: <478424.c3732889595@nixpkgs.nixlore.dev>
In-Reply-To: <478424@nixpkgs.nixlore.dev>
References: <478424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478424#issuecomment-3732889595
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out, all points are part of haskell-updates already. I've reverted the changes to gpgme, so gi-ostree will continue to fail until the branch is merged into staging.
