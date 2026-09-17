From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstflint: 4.37.0-1 -> 4.38.0-1
Date: Thu, 17 Sep 2026 19:26:38 +0000
Message-ID: <564317.patch.6f211dce2113@nixpkgs.nixlore.dev>
In-Reply-To: <564317@nixpkgs.nixlore.dev>
References: <564317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564317/commits/6f211dce211326e3cee0022a5c9847d43f317611
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstflint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index 0c98e515e8f6..0ed0da41717c 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mstflint";
-  version = "4.37.0-1";
+  version = "4.38.0-1";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E6Z/MkDdWH9jQFB/fFPsEz4kxU6DCGnO/4DU6RPu7dM=";
+    hash = "sha256-RX1vfcMPwjKyNpwGJCNJq/dsWQ2vh4HIoVQAVuCAlqQ=";
   };
 
   nativeBuildInputs = [
