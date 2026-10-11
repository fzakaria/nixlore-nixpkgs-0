From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zwave-js-server-python: 0.73.1 -> 0.74.0
Date: Sun, 11 Oct 2026 09:15:46 +0000
Message-ID: <572746.patch.9d25903ab8f6@nixpkgs.nixlore.dev>
In-Reply-To: <572746@nixpkgs.nixlore.dev>
References: <572746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572746/commits/9d25903ab8f699d87ffa0874d738d97b84b4d0af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zwave-js-server-python/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zwave-js-server-python/default.nix b/pkgs/development/python-modules/zwave-js-server-python/default.nix
index 43e06c64c75e..db687315557e 100644
--- a/pkgs/development/python-modules/zwave-js-server-python/default.nix
+++ b/pkgs/development/python-modules/zwave-js-server-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zwave-js-server-python";
-  version = "0.73.1";
+  version = "0.74.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "zwave-js-server-python";
     tag = finalAttrs.version;
-    hash = "sha256-KhVXaqGFbLnaLaP0LbFWV7GiRXycQ00EYaNR8VqtWe8=";
+    hash = "sha256-a4OYCR+Bi1GvE7BgnGm74GDo3xlRAPdIsWMGXwpBolc=";
   };
 
   build-system = [ setuptools ];
