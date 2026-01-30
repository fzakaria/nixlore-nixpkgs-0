From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtr: split man output
Date: Fri, 30 Jan 2026 14:10:53 +0000
Message-ID: <485343.patch.7cf0c30000e8@nixpkgs.nixlore.dev>
In-Reply-To: <485343@nixpkgs.nixlore.dev>
References: <485343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485343/commits/7cf0c30000e81ca4039c2108eb136370eeee1466
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mtr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/mtr/default.nix b/pkgs/tools/networking/mtr/default.nix
index 9f5d1875490f..da646238a720 100644
--- a/pkgs/tools/networking/mtr/default.nix
+++ b/pkgs/tools/networking/mtr/default.nix
@@ -49,6 +49,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     description = "Network diagnostics tool";
     homepage = "https://www.bitwizard.nl/mtr/";
