From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.huaweicloudsdk: 3.1.222 -> 3.1.223
Date: Wed, 25 Nov 2026 11:37:10 +0000
Message-ID: <593008.patch.64ed1a02297d@nixpkgs.nixlore.dev>
In-Reply-To: <593008@nixpkgs.nixlore.dev>
References: <593008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593008/commits/64ed1a02297d5bf0707958343433bf54f9e7bc10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huaweicloudsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdk/default.nix b/pkgs/development/python-modules/huaweicloudsdk/default.nix
index 409ef0b9ade0..76763b77d56c 100644
--- a/pkgs/development/python-modules/huaweicloudsdk/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdk/default.nix
@@ -11,14 +11,14 @@ let
     serviceName:
     buildPythonPackage (finalAttrs: {
       pname = "huaweicloudsdk${serviceName}";
-      version = "3.1.222";
+      version = "3.1.223";
       pyproject = true;
 
       src = fetchFromGitHub {
         owner = "huaweicloud";
         repo = "huaweicloud-sdk-python-v3";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-apFtfjlchWgv3lj1XBGjJ23PFT01tLZCUES7p+m49mQ=";
+        hash = "sha256-jAGdaJmWqFHMhoauDsYmaUj0N7t41oy1MpRzzqC2wBg=";
       };
 
       sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-${serviceName}";
