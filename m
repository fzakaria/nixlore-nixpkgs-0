From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.universal-pidff: 0.2.0 -> 0.2.1
Date: Mon, 02 Feb 2026 23:29:30 +0000
Message-ID: <486417.patch.e65c82f5f0ea@nixpkgs.nixlore.dev>
In-Reply-To: <486417@nixpkgs.nixlore.dev>
References: <486417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486417/commits/e65c82f5f0eaf9ad0f65cfee13dfe267bf652532
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/universal-pidff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/universal-pidff/default.nix b/pkgs/os-specific/linux/universal-pidff/default.nix
index dde28298e15b..d5e2b8c71282 100644
--- a/pkgs/os-specific/linux/universal-pidff/default.nix
+++ b/pkgs/os-specific/linux/universal-pidff/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "universal-pidff";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "JacKeTUs";
     repo = "universal-pidff";
     tag = version;
-    hash = "sha256-qjnQTkQiufHPEwMH+F+XE+VBc/DSTX6d0vxot35xbUc=";
+    hash = "sha256-bDNpDlXut5d4/kNVlPLVw0qJ7X55abAwQTUDLMHc22w=";
   };
 
   postPatch = ''
