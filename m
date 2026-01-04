From: "DroidCoil" <168860683+DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] Update default.nix
Date: Sun, 04 Jan 2026 21:32:37 +0000
Message-ID: <476960.patch.67e228f53f28@nixpkgs.nixlore.dev>
In-Reply-To: <476960@nixpkgs.nixlore.dev>
References: <476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476960/commits/67e228f53f28ea5f3a0a7f4734f2ee387f0744ef
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 17cbb223205e..c3c1d9b988e0 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -172,6 +172,8 @@ stdenv.mkDerivation {
       --replace-fail "cmake_minimum_required(VERSION 3.1.3)" "cmake_minimum_required(VERSION 3.10)"
     substituteInPlace depends/libzip/CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 3.0.2)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace depends/xlsxio/CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
     substituteInPlace depends/googletest/googlemock/CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
   '';
