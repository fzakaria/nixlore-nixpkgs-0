From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncmy: fix src hash
Date: Tue, 30 Dec 2025 20:57:23 +0000
Message-ID: <475410.patch.c58fb597d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <475410@nixpkgs.nixlore.dev>
References: <475410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475410/commits/c58fb597d6aa2b55068f6b52187622ffdbc12241
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-HQZmt22yPYaWfJzL20+jBc855HR4dVW983Z0LrN1Xa0= -> sha256-pWAUvHWtmpPlKh6YGJqhubQzIUSB0LeVanqfziOMWIM=
---
 pkgs/development/python-modules/asyncmy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncmy/default.nix b/pkgs/development/python-modules/asyncmy/default.nix
index 756fda8c3d67..0f7f07627ccb 100644
--- a/pkgs/development/python-modules/asyncmy/default.nix
+++ b/pkgs/development/python-modules/asyncmy/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "long2ice";
     repo = "asyncmy";
     tag = "v${version}";
-    hash = "sha256-HQZmt22yPYaWfJzL20+jBc855HR4dVW983Z0LrN1Xa0=";
+    hash = "sha256-pWAUvHWtmpPlKh6YGJqhubQzIUSB0LeVanqfziOMWIM=";
   };
 
   nativeBuildInputs = [
