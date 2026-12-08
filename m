From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchfin: 0.9.6 -> 1.0.0
Date: Tue, 08 Dec 2026 13:18:11 +0000
Message-ID: <599241.patch.5d8189106232@nixpkgs.nixlore.dev>
In-Reply-To: <599241@nixpkgs.nixlore.dev>
References: <599241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599241/commits/5d8189106232bd40daa245d1547c9978e1322653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
index b3e7bea2bc11..50aedfeea38a 100644
--- a/pkgs/by-name/sw/switchfin/package.nix
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switchfin";
-  version = "0.9.6";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "dragonflylee";
     repo = "switchfin";
     rev = finalAttrs.version;
-    hash = "sha256-TLorF0EMM7UvW9TCnym46s+jRIa0fveJb0XmF6iIuCQ=";
+    hash = "sha256-mytAMifI6/61Fx5+3+uVBAz3vZJr0y3cUzvJaSj4GfM=";
     fetchSubmodules = true;
   };
 
