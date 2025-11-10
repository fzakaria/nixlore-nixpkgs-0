From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.libvalidsdp: 1.1.0 -> 1.1.1
Date: Mon, 10 Nov 2025 20:48:30 +0000
Message-ID: <460467.patch.5dbc9956c799@nixpkgs.nixlore.dev>
In-Reply-To: <460467@nixpkgs.nixlore.dev>
References: <460467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460467/commits/5dbc9956c799c2fc53fb6f049d17703744c50490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/validsdp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/validsdp/default.nix b/pkgs/development/coq-modules/validsdp/default.nix
index 3668b2a393ee..be02602d279f 100644
--- a/pkgs/development/coq-modules/validsdp/default.nix
+++ b/pkgs/development/coq-modules/validsdp/default.nix
@@ -32,11 +32,11 @@ let
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (range "9.0" "9.1") (isGe "2.3.0") "1.1.0")
+        (case (range "9.0" "9.1") (isGe "2.3.0") "1.1.1")
       ]
       null;
   release = {
-    "1.1.0".sha256 = "sha256-lbESAFBEBpOShNFh6RZQYPLRhdqYvdKBrxJOMy2L+Ws=";
+    "1.1.1".sha256 = "sha256-B+Gy16WjBqqNHvjLE6nBV/ulfDVZUWwA5FO07XnqC60=";
   };
   releaseRev = v: "v${v}";
 
