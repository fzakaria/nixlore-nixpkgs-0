From: "Sven Mattsen" <sven@sven.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ricochet-refresh: 3.0.34 -> 3.0.39
Date: Sat, 03 Jan 2026 05:33:22 +0000
Message-ID: <476510.patch.94848f556ff2@nixpkgs.nixlore.dev>
In-Reply-To: <476510@nixpkgs.nixlore.dev>
References: <476510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476510/commits/94848f556ff2e1e1825c240efbcc95f68f58bbbf
X-GitHub-Login: scm2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index 4333716339c4..8c36c14fbb06 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ricochet-refresh";
-  version = "3.0.34";
+  version = "3.0.39";
 
   src = fetchFromGitHub {
     owner = "blueprint-freespeech";
     repo = "ricochet-refresh";
     tag = "v${finalAttrs.version}-release";
     fetchSubmodules = true;
-    hash = "sha256-/IT3K3PL2fNl4P7xzItVnI8xJx5MmKxhw3ZEX9rN7j4=";
+    hash = "sha256-bKleUuR3dnvZETnMx7FSpVflPB8rcijMhJbuH/MuTWE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
