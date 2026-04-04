From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.powerdns: 1.0.0 -> 1.1.0
Date: Sat, 04 Apr 2026 14:18:17 +0000
Message-ID: <506639.patch.a7707d2712c8@nixpkgs.nixlore.dev>
In-Reply-To: <506639@nixpkgs.nixlore.dev>
References: <506639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506639/commits/a7707d2712c8a514f08358d0337f270db7780fff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/powerdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
index 85cc873ff4b7..8fbd630022df 100644
--- a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-powerdns";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-powerdns";
     tag = "v${version}";
-    hash = "sha256-bdCX1oHFZRYr9PvLVbag/La087DMSXZfZ2W0mXffcUY=";
+    hash = "sha256-YXP+Pd3cwM9rUsvwI58VrVr5yUodsBeP4NCWZI75lvY=";
   };
 
   build-system = [
