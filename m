From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Sun, 20 Sep 2026 07:57:49 +0000
Message-ID: <565068.c5748531455@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5748531455
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Final review result (review-gha, PR head 1b1716ac3)

Both packages build from source with unit suites green on both Linux platforms (final run: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35492678867):

- x86_64-linux and aarch64-linux: **2 packages built: typedb typedb-console**
- Cache delivery proven: `https://attic.candee.baby/nixpkgs-review-gha` (public) holds both outputs, substitutable under the published trust key (verified narinfo + fetch plan locally).
- Commit lint fixed (reworded with force-push after verifying tree-identity and remote state).
- Remaining external dependencies: ofborg package builds + `nixos/tests/typedb.nix` run, and maintainer review/merge. `Lint / nixpkgs-vet` failed on missing KVM on that runner (infra, unrelated). No auto-merge requested; awaiting maintainers.
