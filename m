From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.venstarcolortouch: modernize
Date: Fri, 17 Jul 2026 09:34:22 +0000
Message-ID: <542879.patch.807ab51a375b@nixpkgs.nixlore.dev>
In-Reply-To: <542879@nixpkgs.nixlore.dev>
References: <542879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542879/commits/807ab51a375b25056f4c66b055d606ad4e4917f3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/venstarcolortouch/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/venstarcolortouch/default.nix b/pkgs/development/python-modules/venstarcolortouch/default.nix
index 7fc190106bcb..4f16fe6cfa43 100644
--- a/pkgs/development/python-modules/venstarcolortouch/default.nix
+++ b/pkgs/development/python-modules/venstarcolortouch/default.nix
@@ -11,8 +11,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.22";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
+    pname = "venstarcolortouch";
+    inherit (finalAttrs) version;
     hash = "sha256-R9BJmZcseYlFLcoDUxfH3M0FO5GVsDtw7smK2dmLlNo=";
   };
 
