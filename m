From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vultisig-cli: 0.5.0 -> 0.6.0
Date: Thu, 19 Mar 2026 07:21:46 +0000
Message-ID: <501242.patch.ded9848a75af@nixpkgs.nixlore.dev>
In-Reply-To: <501242@nixpkgs.nixlore.dev>
References: <501242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501242/commits/ded9848a75afaa48bb89fb78d49eabeeb200670f
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vultisig-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vultisig-cli/package.nix b/pkgs/by-name/vu/vultisig-cli/package.nix
index 725b2390e027..4dcaaf14a145 100644
--- a/pkgs/by-name/vu/vultisig-cli/package.nix
+++ b/pkgs/by-name/vu/vultisig-cli/package.nix
@@ -9,20 +9,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vultisig-cli";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vultisig";
     repo = "vultisig-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpWoKxdiUSSI8xGYXmnduJnB3zB3jpBMxz+9eGXJgvM=";
+    hash = "sha256-eQvWD0Jubtp0wfmuTBN4Mr4rKqoEvMiAGI5D8GAHYDY=";
   };
 
   missingHashes = ./missing-hashes.json;
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-ZJfLfaTvJKyCh4FtOs7IyZskBBjrJLjI0/9hphclFvU=";
+    hash = "sha256-SQ2C01dVSzJwzCvJUclcSiGTPz7RJfO3fYPCZbvnAHk=";
   };
 
   nativeBuildInputs = [
