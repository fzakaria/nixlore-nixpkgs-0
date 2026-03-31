From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] octodns-providers.powerdns: 1.0.0 -> 1.2.0
Date: Tue, 31 Mar 2026 02:32:04 +0000
Message-ID: <505165.patch.dc176f5d72b1@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/dc176f5d72b10cf9fe8a61738e73115bd275a7f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/octodns/octodns-powerdns/blob/v1.2.0/CHANGELOG.md
---
 pkgs/by-name/oc/octodns/providers/powerdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
index 85cc873ff4b7..8505e9af995e 100644
--- a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-powerdns";
-  version = "1.0.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-powerdns";
     tag = "v${version}";
-    hash = "sha256-bdCX1oHFZRYr9PvLVbag/La087DMSXZfZ2W0mXffcUY=";
+    hash = "sha256-cTyfgPcZ4Q/jk8UfGhc+wWuEUuWuiLMoijtxTqsK7YY=";
   };
 
   build-system = [
