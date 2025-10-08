From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] safestringlib: fix minimum cmake version error
Date: Wed, 08 Oct 2025 18:45:11 +0000
Message-ID: <450023.patch.703d645eea9a@nixpkgs.nixlore.dev>
In-Reply-To: <450023@nixpkgs.nixlore.dev>
References: <450023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450023/commits/703d645eea9a2df7d0e4188f6fa19cc0108594d0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safestringlib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/safestringlib/package.nix b/pkgs/by-name/sa/safestringlib/package.nix
index ac049eb4a97c..911e981082f9 100644
--- a/pkgs/by-name/sa/safestringlib/package.nix
+++ b/pkgs/by-name/sa/safestringlib/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_UNITTESTS" true)
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   patches = [
