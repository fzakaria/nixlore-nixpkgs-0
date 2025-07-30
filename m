From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: fix eval
Date: Wed, 30 Jul 2025 09:40:01 +0000
Message-ID: <429567.patch.c2d2283f414b@nixpkgs.nixlore.dev>
In-Reply-To: <429567@nixpkgs.nixlore.dev>
References: <429567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429567/commits/c2d2283f414b5f19599a5ccf65d45dad789d3a45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was just broken for ages and no one noticed.

(cherry picked from commit 2ca6167483df074dbb514fd546af74c68c8f48e0)
---
 nixos/release-small.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index ec0490427139..5a845d34f41b 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -103,7 +103,7 @@ rec {
       opensshTest
       php
       postgresql
-      python
+      python3
       release-checks
       rsyslog
       stdenv
