From: =?utf-8?q?Adomas_Jatu=C5=BEis?= <adomixaszvers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shikane: 1.1.0 -> 1.1.1
Date: Thu, 11 Jun 2026 07:50:34 +0000
Message-ID: <530637.patch.42ad0601dae8@nixpkgs.nixlore.dev>
In-Reply-To: <530637@nixpkgs.nixlore.dev>
References: <530637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530637/commits/42ad0601dae873ec6898fb00d3526257cb356b55
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shikane/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shikane/package.nix b/pkgs/by-name/sh/shikane/package.nix
index a8cf49877916..6da46792dce1 100644
--- a/pkgs/by-name/sh/shikane/package.nix
+++ b/pkgs/by-name/sh/shikane/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shikane";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitLab {
     owner = "w0lff";
     repo = "shikane";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YjHFhGP2A8dQTOmeeBqB2ij3Zgs0n/uuisvWTH8fyfQ=";
+    hash = "sha256-gh85a070R4SooghtvumfSED1H12JtOksj7Yk/WHnWck=";
   };
 
-  cargoHash = "sha256-ajmEbE5Y4LkxvYRFE6aBDZxNpGULTmKeu6/k92kWjQg=";
+  cargoHash = "sha256-XKx6jTSAoCC4BM6kmeeEymzRzga15uyIuTxqtdQnru8=";
 
   nativeBuildInputs = [
     installShellFiles
