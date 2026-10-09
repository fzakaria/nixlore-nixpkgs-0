From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: 2.8.0 -> 2.11.1
Date: Fri, 09 Oct 2026 10:37:12 +0000
Message-ID: <572085.patch.4df384b3555a@nixpkgs.nixlore.dev>
In-Reply-To: <572085@nixpkgs.nixlore.dev>
References: <572085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572085/commits/4df384b3555aae7eb906571972bafa8884f6d118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index 4f0681192a14..8c3078260d1d 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cobang";
-  version = "2.8.0";
+  version = "2.11.1";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NU7APm3N3vkUHvsjLnjdn25yf2sslEvB+XzPxhYedQY=";
+    hash = "sha256-NfcXuDFgWhafOII+gCmgVL41ItwcIeF8LKG9U8VBSM4=";
   };
 
   nativeBuildInputs = [
