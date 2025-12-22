From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanri: 0.8.1 -> 0.8.2
Date: Mon, 22 Dec 2025 00:01:43 +0000
Message-ID: <473126.patch.8fe5b85ff12e@nixpkgs.nixlore.dev>
In-Reply-To: <473126@nixpkgs.nixlore.dev>
References: <473126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473126/commits/8fe5b85ff12e48e0aab7be5aef5f615b934290bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 68205b1f7037173fa8eacc5123479e802679c66e)
---
 pkgs/by-name/ka/kanri/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
index 53022bd47288..e879456f7f94 100644
--- a/pkgs/by-name/ka/kanri/package.nix
+++ b/pkgs/by-name/ka/kanri/package.nix
@@ -18,19 +18,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanri";
-  version = "0.8.1";
+  version = "0.8.2";
   src = fetchFromGitHub {
     owner = "kanriapp";
     repo = "kanri";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-pP+q9AD2WATFYWHFitcrebN8y6iGCyXqmQYXCs9Ytf0=";
+    hash = "sha256-HPwCU08cOkQre7ce9IxTbhwf3vi80VTpuLCoIT6b424=";
   };
 
-  cargoHash = "sha256-JLv4YC40VcRMQVgJnunLkFIEfLKUTEDBgNMV6NmMAzA=";
+  cargoHash = "sha256-efzchVrdjcfwLtRd87S4bK6Kqrfcdwthw1F0s557u/Y=";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-z0RLQ6n3hdsaBy3BiIOpuvpPBq3ST02r7lfsGfJypb8=";
+    hash = "sha256-PBhn0VTt+6rf7YTuoVf3L4a6+AoXuad4E20dWiGVOOE=";
   };
 
   nativeBuildInputs = [
