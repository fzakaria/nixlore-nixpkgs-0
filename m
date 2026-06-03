From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenRCT2: Allow Overriding Asset Sources
Date: Wed, 03 Jun 2026 01:38:35 +0000
Message-ID: <527361.r4414881402@nixpkgs.nixlore.dev>
In-Reply-To: <527361@nixpkgs.nixlore.dev>
References: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361#pullrequestreview-4414881402
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing contribution. Thank you! All looks great to me.

While we're cleaning it up, can you throw in a `strictDeps` and `__structuredAttrs` as well?

The other big thing I'd like to get working is Darwin support, but I don't have any Darwin machines to test the build. Would you happen to have one? Additionally, do you know if we should include the replays.zip from the assets in the derivation, and is there any value with including `OpenLauncher` in nixpkgs? (I've never used it.)

## `nixpkgs-review` result for [#527361](https://github.com/NixOS/nixpkgs/pull/527361)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527361`
Commit: [`82a9beb106069c7bad6d4286ac1a698306deb061`](https://github.com/NixOS/nixpkgs/commit/82a9beb106069c7bad6d4286ac1a698306deb061) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82a9beb106069c7bad6d4286ac1a698306deb061..pull/527361/head))
Merge: [`d8669ac4f0e94ba84cb643021b35be365db1a73f`](https://github.com/NixOS/nixpkgs/commit/d8669ac4f0e94ba84cb643021b35be365db1a73f)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/26858070588

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openrct2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openrct2
