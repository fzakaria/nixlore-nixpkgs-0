From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: 3.29.0 -> 3.30.0
Date: Wed, 11 Nov 2026 10:41:29 +0000
Message-ID: <586529.r5857470527@nixpkgs.nixlore.dev>
In-Reply-To: <586529@nixpkgs.nixlore.dev>
References: <586529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586529#pullrequestreview-5857470527
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Requested Change

License does not match the upstream license.

- The Nixpkgs derivation uses `lib.licenses.bsd3`.
- Upstream is licensed under the MIT license.

### LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- The package builds.
  `nix build github:r-ryantm/nixpkgs/bcb7cc456edd97f68452745979b800a7174ebf6a#goose`
- The binary runs.
  - `./result/bin/goose --version`
  - `./result/bin/goose --help`
