From: "Damien Wilson" <damien@absurd.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add damien
Date: Mon, 24 Nov 2025 21:12:30 +0000
Message-ID: <464702.patch.d6c8bd2f2265@nixpkgs.nixlore.dev>
In-Reply-To: <464702@nixpkgs.nixlore.dev>
References: <464702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464702/commits/d6c8bd2f2265888e63c5522f803cd5b3c481764a
X-GitHub-Login: damien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/by-name/lo/localstack/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79912e3c2ab9..66e8f286b625 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5814,6 +5814,12 @@
     githubId = 75175586;
     name = "Douglas Damiano";
   };
+  damien = {
+    email = "damien@absurd.engineering";
+    github = "damien";
+    githubId = 12211;
+    name = "Damien Wilson";
+  };
   DamienCassou = {
     email = "damien@cassou.me";
     github = "DamienCassou";
diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
index f34f54c902fb..9cfb50f3abdb 100644
--- a/pkgs/by-name/lo/localstack/package.nix
+++ b/pkgs/by-name/lo/localstack/package.nix
@@ -70,7 +70,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Fully functional local Cloud stack";
     homepage = "https://github.com/localstack/localstack";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ damien ];
     mainProgram = "localstack";
   };
 })
