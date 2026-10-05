From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.185 -> 3.1.186
Date: Mon, 05 Oct 2026 06:52:16 +0000
Message-ID: <570407.patch.4a57bfcfd04e@nixpkgs.nixlore.dev>
In-Reply-To: <570407@nixpkgs.nixlore.dev>
References: <570407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570407/commits/4a57bfcfd04e7b10195fc6f7e2afbc53fa6aa2de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.185...3.1.186

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.186/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index ca5e3a21c4bd..97a53d49dfb5 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.185";
+  version = "3.1.186";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-SUH3UAM+K4afoV7pPM0p6Y4SMSa9GP2e2V3irywCMbA=";
+    hash = "sha256-o0BlYeNvLe4tHqn6XrB45Dhl5A4WDa7BpOS3FTSpo8I=";
   };
 
   build-system = [ setuptools ];
