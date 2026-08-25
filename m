From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.QuickChick: 2.1.1 -> 2.2.0
Date: Tue, 25 Aug 2026 13:01:32 +0000
Message-ID: <556398.patch.d0d97e961745@nixpkgs.nixlore.dev>
In-Reply-To: <556398@nixpkgs.nixlore.dev>
References: <556398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556398/commits/d0d97e961745a62e5b75b9c5040a6c983631426b
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/QuickChick/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/QuickChick/default.nix b/pkgs/development/rocq-modules/QuickChick/default.nix
index 5862733207f0..8dd67f7d8dc9 100644
--- a/pkgs/development/rocq-modules/QuickChick/default.nix
+++ b/pkgs/development/rocq-modules/QuickChick/default.nix
@@ -25,6 +25,7 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
+        (case (lib.versions.range "9.0" "9.2") lib.pred.true "2.2.0")
         (case (lib.versions.range "8.20" "9.1") lib.pred.true "2.1.1")
         (case (lib.versions.range "8.13" "8.16") lib.pred.true "1.6.5")
         (case "8.13" lib.pred.true "1.5.0")
@@ -34,6 +35,7 @@
         (case "8.9" lib.pred.true "1.1.0")
       ]
       null;
+  release."2.2.0".hash = "sha256-uVOYyl0xZXlxQthU78mQxZTy5tJfmay8KUz9koIpAFk=";
   release."2.1.1".hash = "sha256-tcZFpf8joEdVCgy1oKWdaM/9q3EMsF/jT+zz+kIsix8=";
   release."2.0.4".hash = "sha256-WD8B+n8gyGctHMO+M8201Ca3Uw8zCWYsOatSNGCf0/s=";
   release."2.0.2".hash = "sha256-xxKkwDRjB8nUiXNhein1Ppn0DP5FZ13J90xUPAnQBbs=";
