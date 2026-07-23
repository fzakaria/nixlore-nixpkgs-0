From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Thu, 23 Jul 2026 16:02:00 +0000
Message-ID: <541797.c5060606884@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5060606884
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've realized that my new `rocq-modules/coq/default.nix` was duplicating the logic that existed in the `logic/coq/default.nix` derivation (which was already a package only providing the compat binaries on top of `rocq-core`), so I've removed it from the PR, imported your new commits, and fixed the merge conflict after the update of Rocq. The current PR appears to be compatible with the current Coq Nix Toolbox, so that's good news :) Testing at https://github.com/rocq-community/coq-nix-toolbox/pull/492
