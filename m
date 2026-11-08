From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-atlas: 0.16.3 -> 0.16.4
Date: Sun, 08 Nov 2026 10:06:18 +0000
Message-ID: <583549.r5817469973@nixpkgs.nixlore.dev>
In-Reply-To: <583549@nixpkgs.nixlore.dev>
References: <583549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583549#pullrequestreview-5817469973
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- License still matches the upstream license.
- The package builds.
  `nix build github:r-ryantm/nixpkgs/c51afc7e895dbe49cd2081f7fc1d99e1af09397b#nim-atlas`
- The binaries run.
  - `./result/bin/atlas --version`
  - `./result/bin/atlas --help`
  - `./result/bin/atlasrun --version`
  - `./result/bin/atlasrun --help`

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
