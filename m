From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xl2tpd: 1.3.20 -> 1.3.21
Date: Sat, 28 Nov 2026 03:35:24 +0000
Message-ID: <594442.patch.9f3c610531c2@nixpkgs.nixlore.dev>
In-Reply-To: <594442@nixpkgs.nixlore.dev>
References: <594442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594442/commits/9f3c610531c2c70a1a2a7899546db68c148c6e65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xl2tpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xl2tpd/package.nix b/pkgs/by-name/xl/xl2tpd/package.nix
index 2476e108be85..25b63fdf1bfb 100644
--- a/pkgs/by-name/xl/xl2tpd/package.nix
+++ b/pkgs/by-name/xl/xl2tpd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xl2tpd";
-  version = "1.3.20";
+  version = "1.3.21";
 
   src = fetchFromGitHub {
     owner = "xelerance";
     repo = "xl2tpd";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-T4oEMMLb/SPkXfJ55fxBx9ii98qZVZRxPoU/eXlKb4U=";
+    sha256 = "sha256-Vq7ZxgcwOhauem456D8FC81bQtuTXldJ0/eE+8Jx7Fo=";
   };
 
   buildInputs = [ libpcap ];
