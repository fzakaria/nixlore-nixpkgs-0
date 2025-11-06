From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m2-planet: 1.12.0 -> 1.13.1
Date: Thu, 06 Nov 2025 13:14:03 +0000
Message-ID: <459147.patch.ba51cc27e7bc@nixpkgs.nixlore.dev>
In-Reply-To: <459147@nixpkgs.nixlore.dev>
References: <459147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459147/commits/ba51cc27e7bc3d63243b3cdf3f863c3981ff2122
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m2/m2-planet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m2/m2-planet/package.nix b/pkgs/by-name/m2/m2-planet/package.nix
index 2fd86da7f1ba..d209d604a241 100644
--- a/pkgs/by-name/m2/m2-planet/package.nix
+++ b/pkgs/by-name/m2/m2-planet/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "m2-planet";
-  version = "1.12.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "oriansj";
     repo = "M2-Planet";
     rev = "Release_${finalAttrs.version}";
-    hash = "sha256-qig+E9rrg168yYTR5n1Y9Iqy1NX+8GOraMhsr7id4lk=";
+    hash = "sha256-4wT4HMtos1zKsASfNMsgh3CeLiPSO0/PYgGMSdtVFFg=";
   };
 
   # Don't use vendored M2libc
