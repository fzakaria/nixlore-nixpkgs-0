From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.containers-imperative: fix after libcap-text-verifier
Date: Mon, 10 Aug 2026 12:55:37 +0000
Message-ID: <551135.patch.5d9a8c53bd99@nixpkgs.nixlore.dev>
In-Reply-To: <551135@nixpkgs.nixlore.dev>
References: <551135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551135/commits/5d9a8c53bd998843740e7eae1b73cb66d1d9f8e0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/341491948/step/7/log/tail
---
 nixos/tests/containers-imperative.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 752630e898b3..ad029d3aa309 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -47,6 +47,7 @@
           stdenv
           stdenvNoCC
           emptyContainer.config.containers.foo.path
+          libcap-text-verifier
           libxslt
           desktop-file-utils
           texinfo
