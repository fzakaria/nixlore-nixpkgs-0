From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Wed, 25 Mar 2026 01:28:35 +0000
Message-ID: <497946.c4122521398@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4122521398
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jthulhu @Coda-Coda — the community overlay I mentioned is experimentally up at [nadja-y/lean.nix](https://github.com/nadja-y/lean.nix). `lakeWithPackages` provides dev shells with Hydra-cached dependencies. Feedback and testing welcome.

Just a heads up: `leanPackages` has not been built on Hydra yet, so this is a build-your-own-mathlib moment for now.

**Update:** while building out the dev shell tooling, I found that binary patching `pkgs.lean4` resolves the LSP integration problem without improper mutation of the user's project directory — would welcome thoughts on whether this is a good fit for nixpkgs. Drafting a follow-up PR with a Hydra visibility fix and a manual piece.
