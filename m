From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nanosaur2: add iedame to maintainers
Date: Thu, 10 Dec 2026 17:36:03 +0000
Message-ID: <600436.patch.620d7289ee15@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/620d7289ee15e1c9fa6360a9fa7b2d11e51acd92
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/na/nanosaur2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanosaur2/package.nix b/pkgs/by-name/na/nanosaur2/package.nix
index e3b9bc976aa0..7e4b31dbf7d4 100644
--- a/pkgs/by-name/na/nanosaur2/package.nix
+++ b/pkgs/by-name/na/nanosaur2/package.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/jorio/Nanosaur2";
     license = lib.licenses.cc-by-sa-40;
     mainProgram = "Nanosaur2";
-    maintainers = with lib.maintainers; [ lux ];
+    maintainers = with lib.maintainers; [
+      iedame
+      lux
+    ];
     platforms = lib.platforms.linux;
   };
 }
