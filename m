From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: 0.17.5 -> 0.17.6
Date: Sat, 05 Dec 2026 09:17:37 +0000
Message-ID: <597859.patch.b6c7ec642af7@nixpkgs.nixlore.dev>
In-Reply-To: <597859@nixpkgs.nixlore.dev>
References: <597859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597859/commits/b6c7ec642af786327ad6eb2eb80e20b6f39fab03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
index 2a587ec21130..0cf150cd4996 100644
--- a/pkgs/by-name/ch/chroncal/package.nix
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -9,17 +9,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chroncal";
-  version = "0.17.5";
+  version = "0.17.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DouglasdeMoura";
     repo = "chroncal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lPTM11K+8VxTn4a6IzV7Ae3OFq1BMrfEwnPncSgE5CE=";
+    hash = "sha256-tgf1YJCSU85j0C1wffhXGj9tdahHphUo/IOM9uJ0JBs=";
   };
 
-  vendorHash = "sha256-7QW8BQ+5Vj6eGECLxbaiZ2CEgHYIbi55g+Rzmf/txcw=";
+  vendorHash = "sha256-beevomokheCfqU4uyErIrHbzZfZbVSEsxe4XTJFA7IQ=";
 
   nativeBuildInputs = [
     writableTmpDirAsHomeHook # multiple tests need a writable $HOME for the database
