From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] etcd: bump versions
Date: Wed, 12 Nov 2025 13:50:44 +0000
Message-ID: <460930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460930
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* etcd: etcd_3_5 -> etcd_3_6
  - nixos/rl-2511: add etcd upgrade note
* etcd_3_6: 3.6.5 -> 3.6.6
  https://github.com/etcd-io/etcd/releases/tag/v3.6.6
* etcd_3_5: 3.5.24 -> 3.5.25
  https://github.com/etcd-io/etcd/releases/tag/v3.5.25
* etcd_3_4: 3.4.38 -> 3.4.39
  https://github.com/etcd-io/etcd/releases/tag/v3.4.39

Testing done:
> nix build .#etcd_3_6.passthru.tests.{single-node,multi-node}
> nix build .#etcd_3_5.passthru.tests.{single-node,multi-node}
> nix build .#etcd_3_4.passthru.tests.{single-node,multi-node}
> nix build .#k3s.passthru.tests.etcd

- I have seamless upgraded my etcd cluster from 3.5.x to 3.6.6 and I'm not aware of a problem.

CC @dtomvan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460930
base-commit: 6061e46cdad6c2a916875c2031aa0b8765aacb06
