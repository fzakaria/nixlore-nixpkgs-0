From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amplitude-analytics: 1.2.3 -> 1.3.0
Date: Sun, 18 Oct 2026 05:33:51 +0000
Message-ID: <575491.patch.484a8e0db746@nixpkgs.nixlore.dev>
In-Reply-To: <575491@nixpkgs.nixlore.dev>
References: <575491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575491/commits/484a8e0db746619069a66c0cb0714836c180a23a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amplitude-analytics/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/amplitude-analytics/default.nix b/pkgs/development/python-modules/amplitude-analytics/default.nix
index 0f506a7e5322..645495c5f0bf 100644
--- a/pkgs/development/python-modules/amplitude-analytics/default.nix
+++ b/pkgs/development/python-modules/amplitude-analytics/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "amplitude-analytics";
-  version = "1.2.3";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amplitude";
     repo = "Amplitude-Python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-on4TJPiPyznYkBeJsTd7W59KhN7UaSX5+XJaSjkqFaE=";
+    hash = "sha256-KX0XTQK09S3pJfHp89V4CQQi3U5NxHSl+8Wy8ZLM670=";
   };
 
   build-system = [ setuptools ];
