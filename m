From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyglossary: 5.4.2 -> 5.5.0
Date: Sun, 08 Nov 2026 13:41:12 +0000
Message-ID: <584949.patch.31153d5b53e6@nixpkgs.nixlore.dev>
In-Reply-To: <584949@nixpkgs.nixlore.dev>
References: <584949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584949/commits/31153d5b53e602ad0861f04bf4634a70dcb6ef9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglossary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyglossary/default.nix b/pkgs/development/python-modules/pyglossary/default.nix
index f8023ecc2851..aa2ce97f57df 100644
--- a/pkgs/development/python-modules/pyglossary/default.nix
+++ b/pkgs/development/python-modules/pyglossary/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyglossary";
-  version = "5.4.2";
+  version = "5.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ilius";
     repo = "pyglossary";
     tag = finalAttrs.version;
-    hash = "sha256-Q2QS/Kg4iN1WMFTADfoqN9UC9da/5Bcp7ZjiZ5V3InM=";
+    hash = "sha256-1paJ3P83vNvUALi+3HMF4O11RaNc8o33uFjKPJMYYuw=";
   };
 
   build-system = [
