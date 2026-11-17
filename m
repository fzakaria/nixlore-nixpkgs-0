From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecspresso: 2.8.8 -> 3.0.0
Date: Tue, 17 Nov 2026 04:50:31 +0000
Message-ID: <589323.patch.81e419db2bac@nixpkgs.nixlore.dev>
In-Reply-To: <589323@nixpkgs.nixlore.dev>
References: <589323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589323/commits/81e419db2bacb85e2e6637a61d5dce9115b12f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecspresso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/ecspresso/package.nix b/pkgs/by-name/ec/ecspresso/package.nix
index 6fe3ff72ee0c..8563192e1762 100644
--- a/pkgs/by-name/ec/ecspresso/package.nix
+++ b/pkgs/by-name/ec/ecspresso/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "ecspresso";
-  version = "2.8.8";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "kayac";
     repo = "ecspresso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ryhTkUAVyubDHT3RQ4pppo3tNcLreeWJcj1C/R1u8I=";
+    hash = "sha256-uccB+TDG5Mn5u/NAAtHIDxsPaGdAzN282HyqO4XXY0Q=";
   };
 
   subPackages = [
     "cmd/ecspresso"
   ];
 
-  vendorHash = "sha256-7xUVSXr3xeLu9D8P/ylcQi0yaAYPcmpZuqVOfkNAH0E=";
+  vendorHash = "sha256-5ihAIIO/8wboyek2+oyhUHcaUUFZvPgPveG3+R78YRI=";
 
   ldflags = [
     "-s"
