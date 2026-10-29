From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2: fix import of airgap core image tarballs
Date: Thu, 29 Oct 2026 17:12:43 +0000
Message-ID: <578936.r5700477423@nixpkgs.nixlore.dev>
In-Reply-To: <578936@nixpkgs.nixlore.dev>
References: <578936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578936#pullrequestreview-5700477423
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, sorry for not getting to this earlier!

Also just for the future so things like this don't happen again: could we make sure to run tests for at least one RKE2 version (and K3s, we got lucky that this time only RKE2 broke) before merging PRs to the shared module? I'd say especially when it comes to LLM-assisted ones, but that's mostly coming from my personal opinions about LLMs...

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578936 --additional-package rke2_latest.tests`
Commit: `37f4b9a2f9f14fed604032247dd9e28d4415d36a`

---
### `x86_64-linux`

  ✅ 6 tests built:

- rke2_latest.tests.auto-deploy
- rke2_latest.tests.configuration
- rke2_latest.tests.etcd
- rke2_latest.tests.single-node
- rke2_latest.tests.image-upgrade
- rke2_latest.tests.multi-node

  ✅ 3 packages built:

- rke2_1_34
- rke2 (rke2_1_35, rke2_stable)
- rke2_1_36 (rke2_latest)

Reviewed-by: maevii <maevii@users.noreply.github.com>
