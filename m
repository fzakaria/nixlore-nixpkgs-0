From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.cloudflare: 1.0.0 -> 1.1.0
Date: Sat, 04 Apr 2026 20:25:26 +0000
Message-ID: <506740.patch.7b24fb817ad7@nixpkgs.nixlore.dev>
In-Reply-To: <506740@nixpkgs.nixlore.dev>
References: <506740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506740/commits/7b24fb817ad7b2ab1f1609fbb12e40b42063dfac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/cloudflare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix b/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
index 5e0ecd48837a..43c56a66155e 100644
--- a/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-cloudflare";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-cloudflare";
     tag = "v${version}";
-    hash = "sha256-8ORqUGmbmKQ1QbGLi3TFF9DCgF/raSpSEFZ62NfNAOQ=";
+    hash = "sha256-xVuUmadVhPrsfdEwShacWuf6HvFy280RrBeDjU+869M=";
   };
 
   build-system = [
