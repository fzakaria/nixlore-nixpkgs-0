From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nanosaur: add iedame to maintainers
Date: Thu, 10 Dec 2026 17:36:02 +0000
Message-ID: <600436.patch.7562737366a9@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/7562737366a9a3e6a8a7e51a8ae17dcb6c042643
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/na/nanosaur/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanosaur/package.nix b/pkgs/by-name/na/nanosaur/package.nix
index 025e692e31cf..4f25cc2cae39 100644
--- a/pkgs/by-name/na/nanosaur/package.nix
+++ b/pkgs/by-name/na/nanosaur/package.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/jorio/Nanosaur";
     license = lib.licenses.cc-by-sa-40;
     mainProgram = "Nanosaur";
-    maintainers = with lib.maintainers; [ lux ];
+    maintainers = with lib.maintainers; [
+      iedame
+      lux
+    ];
     platforms = lib.platforms.linux;
   };
 }
