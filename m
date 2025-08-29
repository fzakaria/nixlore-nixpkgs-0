From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.gandi: 1.0.0 -> 1.1.0
Date: Fri, 29 Aug 2025 07:39:44 +0000
Message-ID: <438155.patch.b00231f49c8f@nixpkgs.nixlore.dev>
In-Reply-To: <438155@nixpkgs.nixlore.dev>
References: <438155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438155/commits/b00231f49c8f47b9b3e9c67cfcfecb92f625ad5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/gandi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/gandi/package.nix b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
index a9e434bda87a..32c3c616cb73 100644
--- a/pkgs/by-name/oc/octodns/providers/gandi/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "octodns-gandi";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "octodns";
     repo = "octodns-gandi";
     tag = "v${version}";
-    hash = "sha256-+0djfrlKAb9Rv6eaybGAg5YpS5PK3EHFbG/3bxa6WhQ=";
+    hash = "sha256-0wtG/W5pkatLQ0rXTnbHDoycWOUzOK3fcDQzt93opCc=";
   };
 
   build-system = [
