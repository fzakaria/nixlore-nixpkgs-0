From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-whatsapp: 26.09 -> 26.10
Date: Sat, 17 Oct 2026 07:30:01 +0000
Message-ID: <575162.patch.25dae64a6b62@nixpkgs.nixlore.dev>
In-Reply-To: <575162@nixpkgs.nixlore.dev>
References: <575162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575162/commits/25dae64a6b62005f67c0af7bbda050116b585cb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a95e7ecc12bdfba60b6c39a572ded3f66dfb5064)
---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 3ec20994c647..c1fa5f61fbe2 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -14,20 +14,20 @@
 
 buildGoModule rec {
   pname = "mautrix-whatsapp";
-  version = "26.09";
-  tag = "v0.2609.0";
+  version = "26.10";
+  tag = "v0.2610.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "whatsapp";
     inherit tag;
-    hash = "sha256-u+Ck8ckCbFu+Q7pVM7T05InqDq7NknqYOAb0wis93OU=";
+    hash = "sha256-qovNMS4N6u9dTZj/BDloSpBsDAMmX3GSZDDO6xm4K6U=";
   };
 
   buildInputs = lib.optional (!withGoolm) olm;
   tags = lib.optional withGoolm "goolm";
 
-  vendorHash = "sha256-Kpireqd1Cll0XZvnouUJV4BJYJRWPlhQRDhLekujg60=";
+  vendorHash = "sha256-0/p+Q6dt6n6KFGzMVREX0eeywfi6nl1H1eCYiqNiRtw=";
 
   ldflags = [
     "-s"
