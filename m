From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.43.0 -> 1.46.0
Date: Thu, 12 Feb 2026 02:51:56 +0000
Message-ID: <489633.patch.50a32ac33c2e@nixpkgs.nixlore.dev>
In-Reply-To: <489633@nixpkgs.nixlore.dev>
References: <489633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489633/commits/50a32ac33c2ebe5708e3b91bae0138b69742b3cd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index ef5503d188b1..3b9555e1ede5 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxlint";
-  version = "1.43.0";
+  version = "1.46.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-J32iHYWfUSPgs0TbB9kHxwgdPB7/cPvKTI28K5nUlVU=";
+    hash = "sha256-afUMByoQ/HF/vOi32O7NeVHPojccDjfmA6mUzX3Y5Yc=";
   };
 
-  cargoHash = "sha256-2W0X9uy1V6cKJTjIIWNfd5vhptITrmh6uJYeCleXG8E=";
+  cargoHash = "sha256-9ctPdaobp7WtosHVwiyKnw/pAzELu7C/lpY3n16jk5w=";
 
   nativeBuildInputs = [
     cmake
