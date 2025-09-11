From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] aeron-cpp: remove unneeded cmake flag
Date: Thu, 11 Sep 2025 17:24:59 +0000
Message-ID: <442105.patch.cc038501fd32@nixpkgs.nixlore.dev>
In-Reply-To: <442105@nixpkgs.nixlore.dev>
References: <442105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442105/commits/cc038501fd3279c682ef2c6f34ea9b96c7f2dff0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron-cpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 2260544631f1..b2dacbb8f2bf 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation {
       cd cppbuild/Release
       cmake \
         -G "CodeBlocks - Unix Makefiles" \
-        -DCMAKE_BUILD_TYPE=Release \
         -DAERON_TESTS=OFF \
         -DAERON_SYSTEM_TESTS=OFF \
         -DAERON_BUILD_SAMPLES=OFF \
