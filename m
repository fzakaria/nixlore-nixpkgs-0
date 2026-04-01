From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: make sudo wrappers compatible with nspawn containers
Date: Wed, 01 Apr 2026 16:53:45 +0000
Message-ID: <501951.r4045619420@nixpkgs.nixlore.dev>
In-Reply-To: <501951@nixpkgs.nixlore.dev>
References: <501951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501951#pullrequestreview-4045619420
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general this looks reasonable, but I noticed this now requires the experimental feature `auto-allocate-uids` to be enabled in order to build the tests.

I don't like that one would have to have a specially configured nix installation to be able to test the Mastodon module…

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501951 --package nixosTests.mastodon`
Commit: `c7933357292a3d6871b97198525a3acff40ea210`

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.mastodon.remote-databases
- nixosTests.mastodon.standard
