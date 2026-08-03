From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse-bk64: init at 1.2.2
Date: Mon, 03 Aug 2026 12:28:17 +0000
Message-ID: <548205.r4843986298@nixpkgs.nixlore.dev>
In-Reply-To: <548205@nixpkgs.nixlore.dev>
References: <548205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548205#pullrequestreview-4843986298
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. FWIW, I also get a hang when closing.

(Also tangentially related but really not, getting some gamecontrollerdb clobbers when adding both `banjorecomp` and `zelda64recomp` to `home.packages`)
```
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/084xv5rayj4ira7j0sjmsrip7vkq2is4-zelda64recomp-1.2.2/bin/recompcontrollerdb.txt' and
       >   `/nix/store/g2k2r82z808ps0xygm500g6qxn1437rn-banjorecomp-1.0.2/bin/recompcontrollerdb.txt'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
         nix log /nix/store/85cspy9qzd7myfnrijlvh9d6saz540rj-home-manager-path.drv
```
## :white_check_mark: `nixpkgs-review` result for [#548205](https://github.com/NixOS/nixpkgs/pull/548205)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548205`
Commit: [`59dc89e0275465dbc0000c16f2b0d6308c9aa122`](https://github.com/NixOS/nixpkgs/commit/59dc89e0275465dbc0000c16f2b0d6308c9aa122) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59dc89e0275465dbc0000c16f2b0d6308c9aa122..pull/548205/head))
Merge: [`d6753dff06040a3c2ecbb6654937cb0e7ae4a634`](https://github.com/NixOS/nixpkgs/commit/d6753dff06040a3c2ecbb6654937cb0e7ae4a634)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/30812648587/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lighthouse-bk64

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lighthouse-bk64

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
