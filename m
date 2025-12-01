From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 01 Dec 2025 18:14:43 +0000
Message-ID: <455889.c3598139648@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3598139648
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 The patch files look like this:
```
From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: John Mulligan <jmulligan@redhat.com>
Date: Thu, 17 Apr 2025 13:23:09 -0400
Subject: [PATCH] python-common/cryptotools: use one single dir for cryptotools
```
(Regrettably, the commit hash is zeroed... but my guess is it could be reverse engineered back into the original hashes with enough git digging).

BTW: https://github.com/numinit/nixpkgs/commit/0d2b82ef8b02058269ae8fb7b11e42842244f26b

Have to clean up the commit series, but:

/nix/store/sy25b2dc6cv5lgr2q0ab0ns3y1vk2nyn-vm-test-run-basic-multi-node-ceph-cluster
/nix/store/mw178ixr5vp6d6r56494d86nkzs58mw8-vm-test-run-basic-single-node-ceph-cluster
/nix/store/ng7qzf43b7qm7xlw2i9h3haqfb5i2xl6-vm-test-run-basic-single-node-ceph-cluster-bluestore
/nix/store/w3rbrh6whfa7688524b9hanr2hmlx6qj-vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt

:smile:
