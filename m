From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.gandi: 1.1.0 -> 1.2.0
Date: Sat, 04 Apr 2026 10:55:45 +0000
Message-ID: <506572.patch.be488cb0e20f@nixpkgs.nixlore.dev>
In-Reply-To: <506572@nixpkgs.nixlore.dev>
References: <506572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506572/commits/be488cb0e20f674795c598766c07423f6146785f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/gandi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/gandi/package.nix b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
index 00bfe7011e76..98d8da2691b5 100644
--- a/pkgs/by-name/oc/octodns/providers/gandi/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-gandi";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-gandi";
     tag = "v${version}";
-    hash = "sha256-0wtG/W5pkatLQ0rXTnbHDoycWOUzOK3fcDQzt93opCc=";
+    hash = "sha256-HUAWGJ4/v1YxaCskgIqh53M4nH9AlK9xHyGQhe5P6UE=";
   };
 
   build-system = [
