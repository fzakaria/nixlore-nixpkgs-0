From: "Tristan Helmich" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndppd: 0.2.5 -> 0.2.6
Date: Sun, 22 Mar 2026 20:44:14 +0000
Message-ID: <502302.patch.43019792096d@nixpkgs.nixlore.dev>
In-Reply-To: <502302@nixpkgs.nixlore.dev>
References: <502302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502302/commits/43019792096d2c64ff5db1727cfdaf75267acfcd
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndppd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndppd/package.nix b/pkgs/by-name/nd/ndppd/package.nix
index 5340b7347ec5..bcc227e4ee5a 100644
--- a/pkgs/by-name/nd/ndppd/package.nix
+++ b/pkgs/by-name/nd/ndppd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ndppd";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "DanielAdolfsson";
     repo = "ndppd";
     rev = finalAttrs.version;
-    sha256 = "0niri5q9qyyyw5lmjpxk19pv3v4srjvmvyd5k6ks99mvqczjx9c0";
+    sha256 = "sha256-FqOoN7MxewmOxd4SKnOx4W/c3X4Jso/kFdiTzIRqHaw=";
   };
 
   nativeBuildInputs = [ gzip ];
