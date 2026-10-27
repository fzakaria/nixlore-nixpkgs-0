From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmake: 3.1.1 -> 3.1.2
Date: Tue, 27 Oct 2026 09:48:20 +0000
Message-ID: <579603.patch.15dd40c03f1f@nixpkgs.nixlore.dev>
In-Reply-To: <579603@nixpkgs.nixlore.dev>
References: <579603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579603/commits/15dd40c03f1f4cbd7cffcc687e49f5c391410a59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmake/package.nix b/pkgs/by-name/xm/xmake/package.nix
index 115c2ff5ad7b..e27f2f2c02e6 100644
--- a/pkgs/by-name/xm/xmake/package.nix
+++ b/pkgs/by-name/xm/xmake/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmake";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "xmake-io";
     repo = "xmake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AzGHE1VAsS7CMU5HE177eoUg5DDwPf74rf5iwsGuGqg=";
+    hash = "sha256-JrO5P3JaO4vxcDVbexzbEJqNxM8b/pbVbIqQ/hmwVE8=";
     fetchSubmodules = true;
   };
 
