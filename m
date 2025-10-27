From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Mon, 27 Oct 2025 08:31:08 +0000
Message-ID: <452254.c3450049852@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-3450049852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handing over to @sternenseemann again. We achieved most of what I outlined in https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3396997119, except for my own https://github.com/NixOS/nixpkgs/pull/441204 - hopefully I will find more time for that soon.

https://github.com/NixOS/nixpkgs/pull/445672 is in a good shape now, would be great if we can get that in soon. I still wanted to do some builds, too.

We have the notifications for this cycle in https://github.com/NixOS/nixpkgs/issues/453312 - so far, I have not noticed higher engagement, yet.

The latest rebuild for this PR is almost through, hydra burned through most of the remaining jobs in the last hour. https://github.com/cdepillabout/nix-haskell-updates-status is not updated, yet. Will have to see whether there are any new failures that require notification as well - `nix-paths` is already being prepared for in https://github.com/NixOS/cabal2nix/pull/683.

Next up: We need to actually fix the regressions on this branch, most importantly HLS (@maralorn).
