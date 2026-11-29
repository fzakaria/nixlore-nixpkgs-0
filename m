From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nanosaur: add iedame to maintainers
Date: Sun, 29 Nov 2026 14:31:35 +0000
Message-ID: <595057.patch.d744ef7ec162@nixpkgs.nixlore.dev>
In-Reply-To: <595057@nixpkgs.nixlore.dev>
References: <595057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595057/commits/d744ef7ec1623d3276177ebc65c410e31a919427
X-GitHub-Login: iedame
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
