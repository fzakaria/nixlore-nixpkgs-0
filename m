From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.srsly: 2.5.3 -> 2.5.6
Date: Tue, 10 Nov 2026 04:05:07 +0000
Message-ID: <585904.patch.7f7e362dbb62@nixpkgs.nixlore.dev>
In-Reply-To: <585904@nixpkgs.nixlore.dev>
References: <585904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585904/commits/7f7e362dbb62d9b9d3a8e702a71aac7aed5adadd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/srsly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
index 72aeeff6e996..165398809276 100644
--- a/pkgs/development/python-modules/srsly/default.nix
+++ b/pkgs/development/python-modules/srsly/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "srsly";
-  version = "2.5.3";
+  version = "2.5.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "srsly";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-dZuw0+tNIMseznGBQwIS6uICZEozkBWzF7FMQIo0Tbo=";
+    hash = "sha256-LX1B7DhM5UMhMB1t049Tac4z2OcDMbWjF/ZKsVQd1hE=";
   };
 
   build-system = [
