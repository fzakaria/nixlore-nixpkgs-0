From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlfut: 1.6.4 -> 1.6.5
Date: Wed, 20 May 2026 09:28:56 +0000
Message-ID: <522191.patch.ab565177eccb@nixpkgs.nixlore.dev>
In-Reply-To: <522191@nixpkgs.nixlore.dev>
References: <522191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522191/commits/ab565177eccba46d45a5e231c99632331c736807
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlfut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smlfut/package.nix b/pkgs/by-name/sm/smlfut/package.nix
index b8d1b07c4785..52a531aec026 100644
--- a/pkgs/by-name/sm/smlfut/package.nix
+++ b/pkgs/by-name/sm/smlfut/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "smlfut";
-  version = "1.6.4";
+  version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "diku-dk";
     repo = "smlfut";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xICcobdvSdHZfNxz4WRDOsaL4JGFRK7LmhMzKOZY5FY=";
+    hash = "sha256-7swEiQpuSPPfXfjjm9+LcOOF+RqXVPF7VRVhtOTS+Sc=";
   };
 
   enableParallelBuilding = true;
