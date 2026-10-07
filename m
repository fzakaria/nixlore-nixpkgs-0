From: "dialga-cmd" <adityaraj1234@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lucidgrasp: enable strictDeps and structured attrs
Date: Wed, 07 Oct 2026 08:41:11 +0000
Message-ID: <571218.patch.48ab1a5a0bbc@nixpkgs.nixlore.dev>
In-Reply-To: <571218@nixpkgs.nixlore.dev>
References: <571218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571218/commits/48ab1a5a0bbce207359c9ef6d46904e8ccad42ab
X-GitHub-Login: dialga-cmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucidgrasp/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lucidgrasp/package.nix b/pkgs/by-name/lu/lucidgrasp/package.nix
index a2530bbc8eec..bed9937707b0 100644
--- a/pkgs/by-name/lu/lucidgrasp/package.nix
+++ b/pkgs/by-name/lu/lucidgrasp/package.nix
@@ -10,6 +10,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "lucidgrasp";
   version = "1.2.3";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dialga-cmd";
@@ -36,4 +38,4 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "LucidGrasp";
     platforms = lib.platforms.linux;
   };
-})
\ No newline at end of file
+})
