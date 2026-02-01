From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra-html5: set pname
Date: Sun, 01 Feb 2026 12:00:08 +0000
Message-ID: <485912.patch.f3cdc846bd6b@nixpkgs.nixlore.dev>
In-Reply-To: <485912@nixpkgs.nixlore.dev>
References: <485912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485912/commits/f3cdc846bd6b766ff608a48e9ec6a55b45326036
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra-html5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index 4ae3a8d8c9a6..72a7d8397ea8 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -7,7 +7,7 @@
   gitUpdater,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
-  name = "xpra-html5";
+  pname = "xpra-html5";
   version = "17.1";
 
   src = fetchFromGitHub {
