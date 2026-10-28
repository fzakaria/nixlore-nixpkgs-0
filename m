From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjs: 140.1 -> 140.2
Date: Wed, 28 Oct 2026 01:07:51 +0000
Message-ID: <579878.patch.3ae451b00ee7@nixpkgs.nixlore.dev>
In-Reply-To: <579878@nixpkgs.nixlore.dev>
References: <579878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579878/commits/3ae451b00ee752bfbc683c474c890dcfba917ada
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cj/cjs/package.nix b/pkgs/by-name/cj/cjs/package.nix
index 8c885d1ccd60..f23156b31f0f 100644
--- a/pkgs/by-name/cj/cjs/package.nix
+++ b/pkgs/by-name/cj/cjs/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cjs";
-  version = "140.1";
+  version = "140.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cjs";
     tag = finalAttrs.version;
-    hash = "sha256-KGcu7QkocH1FeO5Dt2GBC1Y+xYk7OqgvAF7DAJHzn/I=";
+    hash = "sha256-gwGS9OIHycPkbHYcfaUW/M5UMi7QepY7pqaL/Ykl8vg=";
   };
 
   outputs = [
