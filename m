From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: split doc & man outputs
Date: Thu, 22 Jan 2026 13:02:56 +0000
Message-ID: <482672.patch.1ae838fa6b21@nixpkgs.nixlore.dev>
In-Reply-To: <482672@nixpkgs.nixlore.dev>
References: <482672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482672/commits/1ae838fa6b21bb6f26f56297a47888f1f74e5675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysstat/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sy/sysstat/package.nix b/pkgs/by-name/sy/sysstat/package.nix
index 26345b355872..12388a29bb87 100644
--- a/pkgs/by-name/sy/sysstat/package.nix
+++ b/pkgs/by-name/sy/sysstat/package.nix
@@ -38,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     "install_man"
   ];
 
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
   patches = [ ./install.patch ];
 
   meta = {
