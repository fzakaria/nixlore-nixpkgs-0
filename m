From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino2: 2.5.5 -> 2.5.6
Date: Sun, 18 Oct 2026 01:51:37 +0000
Message-ID: <575462.patch.88b24def9429@nixpkgs.nixlore.dev>
In-Reply-To: <575462@nixpkgs.nixlore.dev>
References: <575462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575462/commits/88b24def9429f2e9c62cf4d944a9d52d23a21e54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index eba997a88934..72b025800520 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -8,13 +8,13 @@
 (callPackage ./common.nix { }).overrideAttrs (
   finalAttrs: _: {
     pname = "chatterino2";
-    version = "2.5.5";
+    version = "2.5.6";
 
     src = fetchFromGitHub {
       owner = "Chatterino";
       repo = "chatterino2";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-bTf3UECylAdb0l0+tItbhmiyNDSkxY8hgNPJHuOmwtE=";
+      hash = "sha256-vELs8CblNJ3SItg6UDkeHJYLGuteM7pAd2TALdSwB4M=";
       fetchSubmodules = true;
       leaveDotGit = true;
       postFetch = ''
