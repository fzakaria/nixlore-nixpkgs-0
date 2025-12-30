From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awslambdaric: fix src hash
Date: Tue, 30 Dec 2025 21:22:58 +0000
Message-ID: <475420.patch.7edf252bcae2@nixpkgs.nixlore.dev>
In-Reply-To: <475420@nixpkgs.nixlore.dev>
References: <475420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475420/commits/7edf252bcae2c3d9d8e74264da903582627a79c0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-pUVWd4zpmTygndPIy76uVk7+sLCmwQqulLaUI7B0fQc= -> sha256-gwbEDo/LewCb0wTtkw/bF3XSAiSu1ITYHAnuvpNsfs0=
---
 pkgs/development/python-modules/awslambdaric/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index 8483ca9a57d1..3a74d1e2c350 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "aws-lambda-python-runtime-interface-client";
     tag = version;
-    sha256 = "sha256-pUVWd4zpmTygndPIy76uVk7+sLCmwQqulLaUI7B0fQc=";
+    sha256 = "sha256-gwbEDo/LewCb0wTtkw/bF3XSAiSu1ITYHAnuvpNsfs0=";
   };
 
   propagatedBuildInputs = [
