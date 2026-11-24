From: "kaikundrat" <340632580+kaikundrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfmm: add kaikundrat as maintainer
Date: Tue, 24 Nov 2026 14:44:21 +0000
Message-ID: <592603.patch.39df6ca2cee0@nixpkgs.nixlore.dev>
In-Reply-To: <592603@nixpkgs.nixlore.dev>
References: <592603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592603/commits/39df6ca2cee00f88cdfdfcc378c3d9b4b7c67453
X-GitHub-Login: kaikundrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 1 -
 pkgs/by-name/pd/pdfmm/package.nix | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 554e42dd698b..ff861fa4c197 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15037,7 +15037,6 @@
     github = "kaikundrat";
     githubId = 340632580;
   };
-
   kaistarkk = {
     github = "KaiStarkk";
     githubId = 1722064;
diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index 631603b98a66..a97caa3456b5 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -53,7 +53,7 @@ resholve.mkDerivation (finalAttrs: {
     description = "Graphical assistant to reduce the size of a PDF file";
     homepage = "https://github.com/jpfleury/pdfmm";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kaikundrat ];
     mainProgram = "pdfmm";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
