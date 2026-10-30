From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disposable-email-domains: 0.0.286 -> 0.0.287
Date: Fri, 30 Oct 2026 16:37:21 +0000
Message-ID: <581045.patch.26c04acef43c@nixpkgs.nixlore.dev>
In-Reply-To: <581045@nixpkgs.nixlore.dev>
References: <581045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581045/commits/26c04acef43c447cfbf1c166a30698a6702d3617
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disposable-email-domains/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
index 43deb54b8ce7..1301c46b631f 100644
--- a/pkgs/development/python-modules/disposable-email-domains/default.nix
+++ b/pkgs/development/python-modules/disposable-email-domains/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "disposable-email-domains";
-  version = "0.0.286";
+  version = "0.0.287";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "disposable_email_domains";
     inherit (finalAttrs) version;
-    hash = "sha256-Ob7mYhZH+VAhUT+SL6ZZR63qCJ6Iits578m8n/ZLQfs=";
+    hash = "sha256-GbjoYo039WGVQy/q/Fsgv5WMnn9Dr8c352N6MsX5Wkw=";
   };
 
   build-system = [
