From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signxml: 5.3.1 -> 5.4.0
Date: Sat, 05 Dec 2026 16:32:22 +0000
Message-ID: <598005.patch.ea2a15818604@nixpkgs.nixlore.dev>
In-Reply-To: <598005@nixpkgs.nixlore.dev>
References: <598005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598005/commits/ea2a15818604294e1e56ab8ca570b9562075f3a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
index 27c6b260dd14..81bcc9a12900 100644
--- a/pkgs/development/python-modules/signxml/default.nix
+++ b/pkgs/development/python-modules/signxml/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "signxml";
-  version = "5.3.1";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XML-Security";
     repo = "signxml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vFfb1ugFKZDd7gSScXo+bzcCvEW3+TI+Ba6ZtjSyuQ4=";
+    hash = "sha256-VIs4+bubwMdeWoSZJaDs9ZnVb54JJdSBqox12LMrcJw=";
   };
 
   build-system = [
