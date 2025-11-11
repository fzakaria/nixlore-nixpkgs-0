From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-bare: add man output
Date: Tue, 11 Nov 2025 00:09:03 +0000
Message-ID: <460509.patch.db2e38b07d24@nixpkgs.nixlore.dev>
In-Reply-To: <460509@nixpkgs.nixlore.dev>
References: <460509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460509/commits/db2e38b07d2413170e1cef93a631ebf2f134544d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 44fa61e1b947..4f85efa5d080 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -59,6 +59,10 @@ in
 stdenv.mkDerivation rec {
   pname = "retroarch-bare";
   version = "1.21.0";
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "libretro";
