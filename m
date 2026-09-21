From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gajim: update upstream repository
Date: Mon, 21 Sep 2026 10:32:50 +0000
Message-ID: <565492.patch.a8670daabe2d@nixpkgs.nixlore.dev>
In-Reply-To: <565492@nixpkgs.nixlore.dev>
References: <565492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565492/commits/a8670daabe2d77341a586c1d52b701d834467d50
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gajim/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
index 4efefa2f3102..2fc938c59d7a 100644
--- a/pkgs/by-name/ga/gajim/package.nix
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -45,7 +45,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "2.6.0";
 
   src = fetchFromGitLab {
-    domain = "dev.gajim.org";
     owner = "gajim";
     repo = "gajim";
     tag = finalAttrs.version;
@@ -131,7 +130,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "http://gajim.org/";
     description = "XMPP chat client";
     longDescription = "Gajim aims to be an easy to use and fully-featured XMPP client. Just chat with your friends or family, easily share pictures and thoughts or discuss the news with your groups.";
-    changelog = "https://dev.gajim.org/gajim/gajim/-/blob/${finalAttrs.version}/ChangeLog";
+    changelog = "https://gitlab.com/gajim/gajim/-/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       raskin
