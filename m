From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcast-client: 0.1.0-unstable-2024-05-23 -> electron-v2.2.4
Date: Wed, 19 Aug 2026 23:40:10 +0000
Message-ID: <554521.patch.fc816fe7c94d@nixpkgs.nixlore.dev>
In-Reply-To: <554521@nixpkgs.nixlore.dev>
References: <554521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554521/commits/fc816fe7c94d130361b3bf88f8f5cc48f266c9a9
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcast-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcast-client/package.nix b/pkgs/by-name/fc/fcast-client/package.nix
index 49789964b60c..4ba39d34b460 100644
--- a/pkgs/by-name/fc/fcast-client/package.nix
+++ b/pkgs/by-name/fc/fcast-client/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fcast-client";
-  version = "0.1.0-unstable-2024-05-23";
+  version = "electron-v2.2.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
