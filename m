From: "Petr Krutov" <kjubybot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole-ftl: 6.2.3 -> 6.4.1
Date: Mon, 26 Jan 2026 01:22:54 +0000
Message-ID: <483836.patch.0167386850e6@nixpkgs.nixlore.dev>
In-Reply-To: <483836@nixpkgs.nixlore.dev>
References: <483836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483836/commits/0167386850e65aa6a367d7ab34e2f793fa0c0bbb
X-GitHub-Login: kjubybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index c6838e9ea700..21b9aef7bfb9 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pihole-ftl";
-  version = "6.2.3";
+  version = "6.4.1";
 
   src = fetchFromGitHub {
     owner = "pi-hole";
     repo = "FTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d1kpkBKuc30oIT1dRac8gkzh36Yyg80cizNRbyZ4424=";
+    hash = "sha256-OpbBd+HS/gwcWNe/6VB3glout1sifJ8o5EnKuXfyZ/o=";
   };
 
   patches = [
