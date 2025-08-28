From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Thu, 28 Aug 2025 20:37:21 +0000
Message-ID: <437137.c3234869250@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3234869250
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking on Matrix, let’s comment out the warning for now? I am not sure it makes sense to block updating from a release candidate LLVM like this when we’re not even changing the default version yet. The warning seems like it’s more appropriate for `haskell-updates` than for PRs to `master`.
