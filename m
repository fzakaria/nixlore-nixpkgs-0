From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signxml: 5.2.0 -> 5.3.0
Date: Fri, 13 Nov 2026 13:04:40 +0000
Message-ID: <587667.patch.ee236c244512@nixpkgs.nixlore.dev>
In-Reply-To: <587667@nixpkgs.nixlore.dev>
References: <587667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587667/commits/ee236c24451216e63e30eaeb192663918f10c577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
index 502beb9b3ea8..856c6211e2bb 100644
--- a/pkgs/development/python-modules/signxml/default.nix
+++ b/pkgs/development/python-modules/signxml/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "signxml";
-  version = "5.2.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XML-Security";
     repo = "signxml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tTsRAkMWFMz7QFhNXM/9XERJ1q8nEW5sOJL4RXbXzDo=";
+    hash = "sha256-PU4VISGt2gEJ1NOYQjbrn6fZQIc4mARPr4LhpwQxQRs=";
   };
 
   build-system = [
