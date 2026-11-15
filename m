From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_113: 1.13.3 -> 1.13.4
Date: Sun, 15 Nov 2026 23:22:13 +0000
Message-ID: <588794.patch.f20a17a52f71@nixpkgs.nixlore.dev>
In-Reply-To: <588794@nixpkgs.nixlore.dev>
References: <588794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588794/commits/f20a17a52f71e44301bd44b3f4d7408ae98cb74b
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index d0ef3f4d9905..11c034f5b938 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -164,8 +164,8 @@ in
   julia_113 = wrapJulia (
     callPackage
       (import ./generic.nix {
-        version = "1.13.3";
-        hash = "sha256-E8TNBnli1sgf6mAIGSW+nimSpCBCicww3uPd2Wks8xs=";
+        version = "1.13.4";
+        hash = "sha256-VbtEQsiHo+mfKHtTxGf91eeON2NE6iqEhldC0Ton1xw=";
         patches = [
           # Upstream only sets CMAKE_BUILD_RPATH on Darwin (JuliaLang/julia#63103).
           # On Linux in the Nix sandbox, intermediate build tools like llvm-min-tblgen
