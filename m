From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1795176040-g0dd132 -> 0.0.1796068833-g61a0bf
Date: Tue, 01 Dec 2026 02:46:25 +0000
Message-ID: <595916.patch.b806cd10e8b5@nixpkgs.nixlore.dev>
In-Reply-To: <595916@nixpkgs.nixlore.dev>
References: <595916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595916/commits/b806cd10e8b5ab73d3b051f76d8900c134960ace
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index a00071950068..e61f4f8c5e40 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1795176040-g0dd132";
+  version = "0.0.1796068833-g61a0bf";
 
   src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
 
@@ -77,9 +77,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
         hash =
           {
-            x86_64-linux = "sha256-hU6DbBVW8WyFt9+n8pcmahTTe6xGoVbeLUJpZYGIDjU=";
-            aarch64-linux = "sha256-KDVAJAzeMga3pWpyJv9TMyiaA0CVfcjyLbldONIgXOU=";
-            aarch64-darwin = "sha256-bvSDnZiFbzoPTM0H5A7jNfqWrs/JPvMGUHZzRk7GwFE=";
+            x86_64-linux = "sha256-qJ6tkcJRrTp6fRpGOHiANsBim3A/LS2krUW4bMliP/A=";
+            aarch64-linux = "sha256-58yWRiahGZpaQTDfTPwhOwk3y+8H1k3EhIHVhFbAJ2c=";
+            aarch64-darwin = "sha256-9sykbIEeg3BvIs7UPIfTuux6x1QTehecOXy7Psr21MY=";
           }
           .${system'};
       }
