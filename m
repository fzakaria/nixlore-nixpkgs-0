From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usage: 7.1.3 -> 7.3.0
Date: Mon, 09 Nov 2026 06:59:08 +0000
Message-ID: <585286.patch.15a2b64a69a2@nixpkgs.nixlore.dev>
In-Reply-To: <585286@nixpkgs.nixlore.dev>
References: <585286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585286/commits/15a2b64a69a2e3ea033ec0cc004123dda1e6654a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
index 1a90d9d5900c..496e8f219935 100644
--- a/pkgs/by-name/us/usage/package.nix
+++ b/pkgs/by-name/us/usage/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usage";
-  version = "7.1.3";
+  version = "7.3.0";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "usage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7hFlPzV8ezvLsCRECPacU5qogR1fhcXxclJSHtJMwzg=";
+    hash = "sha256-Ldtv/Nb8YA9ov4vFCZm4dFWjp4rKvxPbM2lCk/qPU2A=";
   };
 
-  cargoHash = "sha256-eDHfbjJixhNshMMc9XIQtCzhehk3iFFkFDxaYgAiX+U=";
+  cargoHash = "sha256-urmz4ygdnqVrXoFHleASsLdEodUFQDZGnxgzT2f3QzU=";
 
   # Upstream's releases ship only the `usage` binary.
   cargoBuildFlags = [
