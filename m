From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dgraph: add sarahec as maintainer
Date: Tue, 11 Nov 2025 23:16:18 +0000
Message-ID: <460799.patch.bc6006a0b266@nixpkgs.nixlore.dev>
In-Reply-To: <460799@nixpkgs.nixlore.dev>
References: <460799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460799/commits/bc6006a0b2665bd0ed863a024f47cf780c763078
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dg/dgraph/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dg/dgraph/package.nix b/pkgs/by-name/dg/dgraph/package.nix
index 12c3660c44de..ed43fb9df28a 100644
--- a/pkgs/by-name/dg/dgraph/package.nix
+++ b/pkgs/by-name/dg/dgraph/package.nix
@@ -51,7 +51,10 @@ buildGoModule rec {
   meta = {
     homepage = "https://dgraph.io/";
     description = "Fast, Distributed Graph DB";
-    maintainers = with lib.maintainers; [ sigma ];
+    maintainers = with lib.maintainers; [
+      sarahec
+      sigma
+    ];
     # Apache 2.0 because we use only build "oss"
     license = lib.licenses.asl20;
     mainProgram = "dgraph";
