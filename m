From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-cpp: 10.3.4.1 -> 10.3.5
Date: Wed, 09 Dec 2026 13:39:38 +0000
Message-ID: <599832.patch.7f7522b760e7@nixpkgs.nixlore.dev>
In-Reply-To: <599832@nixpkgs.nixlore.dev>
References: <599832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599832/commits/7f7522b760e7e1a01e2156bc37c64a07839d59e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
index f6da0bf01c50..2b17fa2408ec 100644
--- a/pkgs/by-name/ta/tango-cpp/package.nix
+++ b/pkgs/by-name/ta/tango-cpp/package.nix
@@ -16,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tango-cpp";
-  version = "10.3.4.1";
+  version = "10.3.5";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "cppTango";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-bxP3UH2efUyrOSIHs5SgXWsm+ZvL1lUVJeYxUZT92GQ=";
+    hash = "sha256-NhVnXcNkFXAxEwdDun5qm4/BVTqbzs4SCiMiijNEEJw=";
   };
 
   nativeBuildInputs = [
