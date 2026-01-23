From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosfstools: split doc & man outputs
Date: Fri, 23 Jan 2026 10:05:18 +0000
Message-ID: <482998.patch.2d68f4ff8e54@nixpkgs.nixlore.dev>
In-Reply-To: <482998@nixpkgs.nixlore.dev>
References: <482998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482998/commits/2d68f4ff8e54962778d2fd156a7250e18390af07
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosfstools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index 02fe10faf169..a5092dc65e68 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -51,6 +51,12 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-compat-symlinks" ];
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   nativeCheckInputs = [ xxd ];
   doCheck = true;
 
