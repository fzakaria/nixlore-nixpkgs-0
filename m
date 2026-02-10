From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.stdlib: 9.0.0 -> 9.1.0
Date: Tue, 10 Feb 2026 16:19:55 +0000
Message-ID: <489133.patch.6d1be35e7e0b@nixpkgs.nixlore.dev>
In-Reply-To: <489133@nixpkgs.nixlore.dev>
References: <489133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489133/commits/6d1be35e7e0b1af49275e24b2d06adaecec6250c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/stdlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/stdlib/default.nix b/pkgs/development/rocq-modules/stdlib/default.nix
index a743f9542079..2d5f47c352df 100644
--- a/pkgs/development/rocq-modules/stdlib/default.nix
+++ b/pkgs/development/rocq-modules/stdlib/default.nix
@@ -18,11 +18,11 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.version [
-      (case (range "9.0" "9.1") "9.0.0")
+      (case (range "9.0" "9.1") "9.1.0")
     ] null;
   releaseRev = v: "V${v}";
 
-  release."9.0.0".sha256 = "sha256-2l7ak5Q/NbiNvUzIVXOniEneDXouBMNSSVFbD1Pf8cQ=";
+  release."9.1.0".sha256 = "sha256-D/kCMsJDg5OnP37GhvXIr2Fi/xCbgCCzoikKx5rL6p4=";
 
   mlPlugin = true;
 
