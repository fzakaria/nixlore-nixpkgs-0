From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.15.6 -> 0.17.0
Date: Tue, 24 Feb 2026 23:25:36 +0000
Message-ID: <493841.patch.26e908600fdf@nixpkgs.nixlore.dev>
In-Reply-To: <493841@nixpkgs.nixlore.dev>
References: <493841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493841/commits/26e908600fdf89c6d7e73c835dc9e734e56e8ca8
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 6369f10dd48f..a2d338cbcd97 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -137,16 +137,17 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.15.6";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-II9ffgkMj2yx7Sek5PuAgRnUIS1Kf1UeK71+DwAgBRE=";
+    hash = "sha256-bBoLUcWVsYxtwjJaa1hYTzodRSIT0yoF0raGItPLjR4=";
   };
 
-  vendorHash = "sha256-r7bSHOYAB5f3fRz7lKLejx6thPx0dR4UXoXu0XD7kVM=";
+  vendorHash = "sha256-Lc1Ktdqtv2VhJQssk8K1UOimeEjVNvDWePE9WkamCos=";
+  proxyVendor = true;
 
   env =
     lib.optionalAttrs enableRocm {
