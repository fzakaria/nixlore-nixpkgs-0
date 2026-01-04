From: "DroidCoil" <168860683+DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] Update default.nix
Date: Sun, 04 Jan 2026 21:32:40 +0000
Message-ID: <476960.patch.96583c82b194@nixpkgs.nixlore.dev>
In-Reply-To: <476960@nixpkgs.nixlore.dev>
References: <476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476960/commits/96583c82b19460fa0b9e82155b5f6502e377bd94
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 51a66225018d..5e28d80c40f7 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -197,10 +197,13 @@ stdenv.mkDerivation {
   ];
 
 NIX_CFLAGS_COMPILE = [
-  "-Wno-error=unused-result"
-  "-Wno-unused-result"
-  "-Wno-error=unused-variable"
-  "-Wno-error=deprecated-enum-enum-conversion"
+    "-Wno-error"
+    "-Wno-error=unused-result"
+    "-Wno-unused-result"
+    "-Wno-error=unused-variable"
+    "-Wno-unused-variable"
+    "-Wno-error=deprecated-enum-enum-conversion"
+    "-Wno-deprecated-enum-enum-conversion"
 ] ++ optionals (versionOlder version "0.47") [ "-fpermissive" ];
 
   preFixup = ''
