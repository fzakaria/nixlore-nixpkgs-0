From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 18 Oct 2026 01:25:42 +0000
Message-ID: <548367.r5560931744@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#pullrequestreview-5560931744
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requesting changes for the security-relevant default. We should not reintroduce a [security issue](https://github.com/element-hq/lk-jwt-service/security/advisories/GHSA-hgg4-fhqx-cj2p) in the default config that upstream just fixed (well they fixed it a while ago, we just updated to the fixed version).
