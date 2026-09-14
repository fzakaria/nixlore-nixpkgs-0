From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-unstable: 2.27.2 -> 2.27.3
Date: Mon, 14 Sep 2026 05:07:05 +0000
Message-ID: <563095.patch.ca3e28b81647@nixpkgs.nixlore.dev>
In-Reply-To: <563095@nixpkgs.nixlore.dev>
References: <563095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563095/commits/ca3e28b816470a25360bef7ebb608e795ddeb293
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lilypond-unstable/package.nix b/pkgs/by-name/li/lilypond-unstable/package.nix
index 3bdc739585a8..8c0f135438d4 100644
--- a/pkgs/by-name/li/lilypond-unstable/package.nix
+++ b/pkgs/by-name/li/lilypond-unstable/package.nix
@@ -7,11 +7,11 @@
 
 lilypond.overrideAttrs (
   finalAttrs: prevAttrs: {
-    version = "2.27.2";
+    version = "2.27.3";
 
     src = fetchzip {
       url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor finalAttrs.version}/lilypond-${finalAttrs.version}.tar.gz";
-      hash = "sha256-T6ehlVWtW+hmWMl0C3gf2xQrjQoy7TjZLPfMtRsr22g=";
+      hash = "sha256-DU01LcDvkDcKpjxRCn4QcQnCchJPlFHmQDfovsdvll4=";
     };
 
     patches = [ ];
