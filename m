From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyunormalize: 17.0.0 -> 18.0.0
Date: Mon, 05 Oct 2026 08:48:25 +0000
Message-ID: <570434.patch.faf6d5c8be3b@nixpkgs.nixlore.dev>
In-Reply-To: <570434@nixpkgs.nixlore.dev>
References: <570434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570434/commits/faf6d5c8be3b6ad23cc74a692b517e804ddc49f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyunormalize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
index ab3520d52a00..a307525d9d47 100644
--- a/pkgs/development/python-modules/pyunormalize/default.nix
+++ b/pkgs/development/python-modules/pyunormalize/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyunormalize";
-  version = "17.0.0";
+  version = "18.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlodewijck";
     repo = "pyunormalize";
     tag = "v${version}";
-    hash = "sha256-JDcMWaA6r8YRZYJseyKUyPAInrqHHYhQXYmw9rr3ls4=";
+    hash = "sha256-CEZUCRszPWXqF1qc9bDukZn+xmV6t7U2jfLWRUpew1c=";
   };
 
   build-system = [ setuptools ];
