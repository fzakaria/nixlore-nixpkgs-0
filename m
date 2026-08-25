From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solarus: 2.1.1 -> 2.1.3
Date: Tue, 25 Aug 2026 17:16:00 +0000
Message-ID: <556463.patch.64a6e9150cc7@nixpkgs.nixlore.dev>
In-Reply-To: <556463@nixpkgs.nixlore.dev>
References: <556463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556463/commits/64a6e9150cc71cd2c76ea820175a3a774c09e0dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solarus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index bf0dac5a9855..460a927ab4a2 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solarus";
-  version = "2.1.1";
+  version = "2.1.3";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
     repo = "solarus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V9h27KvBNBGA7mRUkhQn4om7VBTe8ZEgIOBr1aDt8Mo=";
+    hash = "sha256-mneG7hkBRJZHkcBOLCAktgkprOpt8ti2qwtkK0SuMpA=";
   };
 
   outputs = [
