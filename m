From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stable-diffusion-cpp: master-652-92dc726 -> master-707-5a34bc7
Date: Tue, 16 Jun 2026 17:33:38 +0000
Message-ID: <532387.patch.7da547f1460c@nixpkgs.nixlore.dev>
In-Reply-To: <532387@nixpkgs.nixlore.dev>
References: <532387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532387/commits/7da547f1460c8d3dd223708053b03cdfa31d46da
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/leejet/stable-diffusion.cpp/compare/master-652-92dc726...master-707-5a34bc7
---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 198b82c0f8ed..9f74f30be016 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -42,7 +42,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
-  version = "master-652-92dc726";
+  version = "master-707-5a34bc7";
 
   outputs = [
     "out"
