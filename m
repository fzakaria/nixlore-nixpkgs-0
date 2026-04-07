From: "daschinmoy21" <daschinmoyy21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retroshare: require CMake 3.10 in supportlibs
Date: Tue, 07 Apr 2026 14:27:22 +0000
Message-ID: <507625.patch.b8866890e5b9@nixpkgs.nixlore.dev>
In-Reply-To: <507625@nixpkgs.nixlore.dev>
References: <507625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507625/commits/b8866890e5b985a74a9471b317367dd79a897cb6
X-GitHub-Login: daschinmoy21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/applications/networking/p2p/retroshare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
index 1fd659c48e69..4deaf0eca7c8 100644
--- a/pkgs/applications/networking/p2p/retroshare/default.nix
+++ b/pkgs/applications/networking/p2p/retroshare/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
 
     # Update cmake version for supportlibs to fix build with newer cmake
     substituteInPlace supportlibs/udp-discovery-cpp/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.5)"
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   postInstall = ''
