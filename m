From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 11 Mar 2026 20:04:17 +0000
Message-ID: <494583.c4041864759@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4041864759
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494583 -a ceph.passthru.tests.ceph-multi-node -a ceph.passthru.tests.ceph-single-node -a ceph.passthru.tests.ceph-single-node-bluestore -a ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt`
Commit: [`c4800691c6b6daaae5b7a40635a96e6e79cbe938`](https://github.com/NixOS/nixpkgs/commit/c4800691c6b6daaae5b7a40635a96e6e79cbe938) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4800691c6b6daaae5b7a40635a96e6e79cbe938..pull/494583/head))
Merge: [`083544b534680f9613494350f0bf43db5f94d931`](https://github.com/NixOS/nixpkgs/commit/083544b534680f9613494350f0bf43db5f94d931)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/22963998845

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 18 packages built:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- ceph.passthru.tests.ceph-multi-node
- ceph.passthru.tests.ceph-single-node
- ceph.passthru.tests.ceph-single-node-bluestore
- ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- ceph.passthru.tests.ceph-multi-node
- ceph.passthru.tests.ceph-single-node
- ceph.passthru.tests.ceph-single-node-bluestore
- ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt

  :white_check_mark: 11 packages built:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga

EDIT: the NixOS tests failed on aarch64-linux because GH Actions don't support KVM on that architecture.
