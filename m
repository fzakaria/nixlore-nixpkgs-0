From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: 5.1.0 -> 5.2.0
Date: Thu, 12 Nov 2026 06:12:57 +0000
Message-ID: <585431.r5869931460@nixpkgs.nixlore.dev>
In-Reply-To: <585431@nixpkgs.nixlore.dev>
References: <585431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585431#pullrequestreview-5869931460
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- Upstream doesn't have a changelog for `v5.2.0`.
  - https://sourceforge.net/p/squirrel-sql/git/ci/1d14343e11ff9a3c5d08f30aacaeea65bf76b9cb/tree/sql12/core/doc/changes.txt
  - The topmost section is called:
    "Not yet released, available in our GIT repository, snapshots and future releases"
  - And the section below it is called:
    "5.1.0 (03/26/2026)"
  - They probably forgot to add a section for `v5.2.0` when they made the release.
- License still matches the upstream license.
- The package builds.
  `nix build github:r-ryantm/nixpkgs/e26e954d6e6d284815bef58b0b12198d4de01b40#squirrel-sql`
- The binary runs (GUI).
  `./result/bin/squirrel-sql`

https://github.com/user-attachments/assets/1943292a-b00d-4ac0-80fc-b1a2f3852229

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
