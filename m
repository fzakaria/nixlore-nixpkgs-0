From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ms-sys: split man output
Date: Wed, 28 Jan 2026 17:48:34 +0000
Message-ID: <484802.patch.6653fa878e5e@nixpkgs.nixlore.dev>
In-Reply-To: <484802@nixpkgs.nixlore.dev>
References: <484802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484802/commits/6653fa878e5edbe9d1179c15dcdec88a9c731d0a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/ms-sys/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ms/ms-sys/package.nix b/pkgs/by-name/ms/ms-sys/package.nix
index 0d24e50480b1..98c9b8a6c24e 100644
--- a/pkgs/by-name/ms/ms-sys/package.nix
+++ b/pkgs/by-name/ms/ms-sys/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     description = "Program for writing Microsoft-compatible boot records";
     homepage = "https://ms-sys.sourceforge.net/";
