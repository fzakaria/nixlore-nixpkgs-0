From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lintspec: 0.19.0 -> 0.20.0
Date: Tue, 03 Nov 2026 03:24:43 +0000
Message-ID: <582529.patch.9a59d38e84be@nixpkgs.nixlore.dev>
In-Reply-To: <582529@nixpkgs.nixlore.dev>
References: <582529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582529/commits/9a59d38e84be9c06e58cabca0e834ef787d49c6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lintspec/package.nix b/pkgs/by-name/li/lintspec/package.nix
index 32939ada7931..12e3e9c6ce17 100644
--- a/pkgs/by-name/li/lintspec/package.nix
+++ b/pkgs/by-name/li/lintspec/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lintspec";
-  version = "0.19.0";
+  version = "0.20.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "lintspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V5HwQeopWKrq0X8mo33hPEAX/HiQ1t8/gdLzS3fzlD0=";
+    hash = "sha256-sW18AZ7Bpjkp/pruJSD1Ap4xHGWNiCaMwn1mocPg1LU=";
   };
 
-  cargoHash = "sha256-JgU2xsZxO/oCJBE+kv6/bSBSu+ivXd0XbAuMd4KpeYc=";
+  cargoHash = "sha256-Ndev37CKToKyHXexg2SkZIYqmkgoQMQq232r8ZrdaL8=";
   cargoBuildFlags = [
     "--package"
     "lintspec"
