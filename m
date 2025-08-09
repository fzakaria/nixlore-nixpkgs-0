From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Sat, 09 Aug 2025 15:36:40 +0000
Message-ID: <427724.c3171826046@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3171826046
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to run these performance comparison whenever we update `ci/pinned.json`. Thus we can continually monitor the performance of the different implementations. The results of these Eval runs are also used to check for Eval consistency as described in https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3151464867.

The `pull_request` workflow currently doesn't run, yet - and I have no idea why. It fails with an obscure error: https://github.com/NixOS/nixpkgs/actions/runs/16850915977. I had seen this in a different PR already, but wasn't able to fix it, yet. All of this works fine in my fork.
