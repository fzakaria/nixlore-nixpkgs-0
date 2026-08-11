From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 11 Aug 2026 22:32:34 +0000
Message-ID: <524420.r4911326801@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#pullrequestreview-4911326801
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested the update script on your branch and it's updating the versions and hashes appropriately. I had to make a small change, though. See suggestions, sorry for the hassle.

I have not tested the module as a user yet, but from skimming over it, should be all good!

## :white_check_mark: `nixpkgs-review` result for [#524420](https://github.com/NixOS/nixpkgs/pull/524420)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 524420`
Commit: [`a6c52a08b925f993e042fc9042e7fdd4234a1418`](https://github.com/NixOS/nixpkgs/commit/a6c52a08b925f993e042fc9042e7fdd4234a1418) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6c52a08b925f993e042fc9042e7fdd4234a1418..pull/524420/head))
Merge: [`a9c24a8160eb45984636bb3565b6acb6f2c976a7`](https://github.com/NixOS/nixpkgs/commit/a9c24a8160eb45984636bb3565b6acb6f2c976a7)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/31540652303/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pelican-panel
- pelican-wings

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pelican-panel
- pelican-wings
