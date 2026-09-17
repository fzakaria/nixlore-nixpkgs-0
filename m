From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 26.05.4 -> 26.05.5
Date: Thu, 17 Sep 2026 17:32:47 +0000
Message-ID: <563974.r5239236485@nixpkgs.nixlore.dev>
In-Reply-To: <563974@nixpkgs.nixlore.dev>
References: <563974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563974#pullrequestreview-5239236485
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed the diff for this update.

- The change is minimal and scoped to `pkgs/by-name/bo/bookstack/package.nix`: `version`, `src.hash` and `vendorHash`.
- `src.hash` verified: `nix-prefetch-url --unpack` on tag `v26.05.5` yields `sha256-9E0hewzzN4prXUOrokIY6vDZUttv1HpPEd2/sLc0mhM=`.
- `vendorHash` verified by building: `nix-build` produces `bookstack-26.05.5` successfully.
- Commit message follows the nixpkgs convention and the `backport release-26.05` label is present (CVE-2026-89022 affects both 26.05 and unstable).

Not exercised locally: `nixosTests.bookstack` and `nixpkgs-review` across platforms.
