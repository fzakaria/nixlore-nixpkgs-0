From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.36 -> LTS 24.38
Date: Thu, 23 Apr 2026 10:21:32 +0000
Message-ID: <510883.c4303606413@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883#issuecomment-4303606413
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about optimistically merging https://github.com/NixOS/nixpkgs/pull/507578 into `staging`, but also picking it to `haskell-updates` and building with it in the next iteration? If we see significant problems, we can back it out of staging before the next staging-next cycle. If not, it's already in there, no matter how our next cycle looks.
