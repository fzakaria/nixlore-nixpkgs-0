From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add gaupee as maintainer for : helmfile, kpt, kubeseal
Date: Fri, 20 Nov 2026 10:49:15 +0000
Message-ID: <590808.patch.ff71cdd0cac7@nixpkgs.nixlore.dev>
In-Reply-To: <590808@nixpkgs.nixlore.dev>
References: <590808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590808/commits/ff71cdd0cac7ba70b5958b0b1b19a963a2d3d6ed
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmfile/package.nix | 1 +
 pkgs/by-name/kp/kpt/package.nix      | 2 +-
 pkgs/by-name/ku/kubeseal/package.nix | 5 ++++-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
index 45b0a4fc6f2c..169e86a85355 100644
--- a/pkgs/by-name/he/helmfile/package.nix
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -58,6 +58,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       yurrriq
+      gaupee
     ];
   };
 })
diff --git a/pkgs/by-name/kp/kpt/package.nix b/pkgs/by-name/kp/kpt/package.nix
index a4a30e4e3057..2add69b130a3 100644
--- a/pkgs/by-name/kp/kpt/package.nix
+++ b/pkgs/by-name/kp/kpt/package.nix
@@ -30,6 +30,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "kpt";
     homepage = "https://github.com/kptdev/kpt";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ gaupee ];
   };
 })
diff --git a/pkgs/by-name/ku/kubeseal/package.nix b/pkgs/by-name/ku/kubeseal/package.nix
index 0a88f231fb06..665aea8758c7 100644
--- a/pkgs/by-name/ku/kubeseal/package.nix
+++ b/pkgs/by-name/ku/kubeseal/package.nix
@@ -35,6 +35,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/bitnami/sealed-secrets";
     changelog = "https://github.com/bitnami/sealed-secrets/blob/v${finalAttrs.version}/RELEASE-NOTES.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ groodt ];
+    maintainers = with lib.maintainers; [
+      groodt
+      gaupee
+    ];
   };
 })
