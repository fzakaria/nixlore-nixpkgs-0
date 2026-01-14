From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ants: 2.6.4 -> 2.6.5
Date: Wed, 14 Jan 2026 21:31:09 +0000
Message-ID: <480169.patch.1f363886da68@nixpkgs.nixlore.dev>
In-Reply-To: <480169@nixpkgs.nixlore.dev>
References: <480169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480169/commits/1f363886da689c277da638514b377a9495057671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ants/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ants/package.nix b/pkgs/by-name/an/ants/package.nix
index 65ef2a04aa5b..5f131c67ec2b 100644
--- a/pkgs/by-name/an/ants/package.nix
+++ b/pkgs/by-name/an/ants/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ANTs";
-  version = "2.6.4";
+  version = "2.6.5";
 
   src = fetchFromGitHub {
     owner = "ANTsX";
     repo = "ANTs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c2a73OpRE/kCq8gq2DlwTQVZdTfKBuUQN/VeOZEkGIc=";
+    hash = "sha256-6ncoXhIlEjZL7ABdqpupM7ebWKYeUits37SbT0Jr1Lk=";
   };
 
   nativeBuildInputs = [
