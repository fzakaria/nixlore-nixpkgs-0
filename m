From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monzopy: 1.6.0 -> 1.8.0
Date: Tue, 11 Aug 2026 16:18:23 +0000
Message-ID: <551551.patch.fd29dd605893@nixpkgs.nixlore.dev>
In-Reply-To: <551551@nixpkgs.nixlore.dev>
References: <551551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551551/commits/fd29dd6058930948840e2a680cc9ddae85a17ba2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monzopy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monzopy/default.nix b/pkgs/development/python-modules/monzopy/default.nix
index e20cd39fa1c4..700cdbb49d32 100644
--- a/pkgs/development/python-modules/monzopy/default.nix
+++ b/pkgs/development/python-modules/monzopy/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "monzopy";
-  version = "1.6.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JakeMartin-ICL";
     repo = "monzopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NmCnCIOCwlTwSfrJOuXMyzXgsjcYpfFNwi6S0BAatk8=";
+    hash = "sha256-qCFOd+AVofRJ7xkatWVKOhf8V8riTEhrumkpX3HXUSw=";
   };
 
   build-system = [ setuptools ];
