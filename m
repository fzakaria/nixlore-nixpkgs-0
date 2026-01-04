From: "DroidCoil" <168860683+DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] Update default.nix
Date: Sun, 04 Jan 2026 21:32:39 +0000
Message-ID: <476960.patch.d244e131f47c@nixpkgs.nixlore.dev>
In-Reply-To: <476960@nixpkgs.nixlore.dev>
References: <476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476960/commits/d244e131f47c5f0e646a606d3e0c5dd3a3649055
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 0072e9145759..51a66225018d 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -199,6 +199,7 @@ stdenv.mkDerivation {
 NIX_CFLAGS_COMPILE = [
   "-Wno-error=unused-result"
   "-Wno-unused-result"
+  "-Wno-error=unused-variable"
   "-Wno-error=deprecated-enum-enum-conversion"
 ] ++ optionals (versionOlder version "0.47") [ "-fpermissive" ];
 
