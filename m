From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-scq30: 2.12.0 -> 2.13.0
Date: Mon, 19 Oct 2026 22:20:46 +0000
Message-ID: <576144.patch.e1010e52e40f@nixpkgs.nixlore.dev>
In-Reply-To: <576144@nixpkgs.nixlore.dev>
References: <576144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576144/commits/e1010e52e40f67b96af41d020bb8bd97fb5b017a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-scq30/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
index b683747dc683..6a5595919b70 100644
--- a/pkgs/by-name/op/open-scq30/package.nix
+++ b/pkgs/by-name/op/open-scq30/package.nix
@@ -25,13 +25,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "open-scq30";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "Oppzippy";
     repo = "OpenSCQ30";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5/b71nZrvN7Q/56FM/orMz6vb+FKf6k/qqYgusirTyI=";
+    hash = "sha256-u9bOq1oAIrm6161t/SFbPprc9851+Yq38jX43aZ8Ut4=";
   };
 
   nativeBuildInputs = [
@@ -62,7 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxi
   ];
 
-  cargoHash = "sha256-mLKK2J3CJ6qSM5EDjB6LkrFWKxijFl6jjcjrCgXVg8c=";
+  cargoHash = "sha256-R3iSKgNtqMLzKzaAbq6IWvlLNBQpU+21TS7QUjwABYA=";
 
   # Requires headphones
   doCheck = false;
