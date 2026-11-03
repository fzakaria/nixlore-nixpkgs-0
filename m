From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zchunk: 1.5.4 -> 1.5.5
Date: Tue, 03 Nov 2026 20:46:52 +0000
Message-ID: <582822.patch.6a5ae20f713f@nixpkgs.nixlore.dev>
In-Reply-To: <582822@nixpkgs.nixlore.dev>
References: <582822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582822/commits/6a5ae20f713f73c133979e359a1e7d105e9a931a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zchunk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zc/zchunk/package.nix b/pkgs/by-name/zc/zchunk/package.nix
index bbf70ac8712c..de37cfa13d3b 100644
--- a/pkgs/by-name/zc/zchunk/package.nix
+++ b/pkgs/by-name/zc/zchunk/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zchunk";
-  version = "1.5.4";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "zchunk";
     repo = "zchunk";
     rev = finalAttrs.version;
-    hash = "sha256-D9BpdOK2bNkombtDqppuvVhXbs5YG9k0O9+sAsy7d6w=";
+    hash = "sha256-1tpiAk1qfSzP7TQJH3EXj9Op1bDJEqFSPtpWAYwM0Ys=";
   };
 
   nativeBuildInputs = [
