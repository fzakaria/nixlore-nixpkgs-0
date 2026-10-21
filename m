From: "Kazuhiko Sakaguchi" <pi8027@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.mathcomp-zify: fix dependencies
Date: Wed, 21 Oct 2026 14:22:53 +0000
Message-ID: <576863.patch.66a02051c914@nixpkgs.nixlore.dev>
In-Reply-To: <576863@nixpkgs.nixlore.dev>
References: <576863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576863/commits/66a02051c91405ccf6861f04aff41b9b68c4a1bc
X-GitHub-Login: pi8027
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-zify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-zify/default.nix b/pkgs/development/rocq-modules/mathcomp-zify/default.nix
index 21789eefc971..6603b0f206f2 100644
--- a/pkgs/development/rocq-modules/mathcomp-zify/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-zify/default.nix
@@ -3,7 +3,7 @@
   mkRocqDerivation,
   rocq-core,
   mathcomp-boot,
-  mathcomp-fingroup,
+  mathcomp-order,
   mathcomp-algebra,
   stdlib,
   version ? null,
@@ -50,8 +50,8 @@ mkRocqDerivation {
 
   propagatedBuildInputs = [
     mathcomp-boot
+    mathcomp-order
     mathcomp-algebra
-    mathcomp-fingroup
     stdlib
   ];
 
