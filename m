From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarantool: 3.5.0 -> 2.11.8
Date: Sat, 25 Oct 2025 05:07:52 +0000
Message-ID: <455453.patch.7eeb51d3c8c0@nixpkgs.nixlore.dev>
In-Reply-To: <455453@nixpkgs.nixlore.dev>
References: <455453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455453/commits/7eeb51d3c8c0be77489f713d94734461665d4857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarantool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tarantool/package.nix b/pkgs/by-name/ta/tarantool/package.nix
index 38b5771a3560..0b786b192fb2 100644
--- a/pkgs/by-name/ta/tarantool/package.nix
+++ b/pkgs/by-name/ta/tarantool/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tarantool";
-  version = "3.5.0";
+  version = "2.11.8";
 
   src = fetchFromGitHub {
     owner = "tarantool";
     repo = "tarantool";
     tag = finalAttrs.version;
-    hash = "sha256-NU+0R07Qrnew7+HeeJu6QnGfktEXFRxSZFwl48vjGZE=";
+    hash = "sha256-WcOwFzTUdG3CMrbiD/RVdWF2owSFNMOIozbkKM2PpLw=";
     fetchSubmodules = true;
   };
 
