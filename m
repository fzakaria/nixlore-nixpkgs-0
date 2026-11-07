From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: 5.2.1 -> 5.2.2
Date: Sat, 07 Nov 2026 22:58:40 +0000
Message-ID: <583668.r5815462608@nixpkgs.nixlore.dev>
In-Reply-To: <583668@nixpkgs.nixlore.dev>
References: <583668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583668#pullrequestreview-5815462608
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
  `nix build github:r-ryantm/nixpkgs/748e4c5dedb52f97bf52302b156f22ec08f23273#clingcon`
- The binary runs.
  - `./result/bin/clingcon --version`
  - `./result/bin/clingcon --help`

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
