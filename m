From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] bazarr: 1.6.1 -> 1.6.2
Date: Fri, 20 Nov 2026 17:47:31 +0000
Message-ID: <590938.patch.e641c618ab2b@nixpkgs.nixlore.dev>
In-Reply-To: <590938@nixpkgs.nixlore.dev>
References: <590938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590938/commits/e641c618ab2b0051fc2e0fbd0b779b6b02f834d0
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/morpheus65535/bazarr/releases/tag/v1.6.2

(cherry picked from commit 9871fe9f1a1dc9fd3cca15c488c29a705041df99)
---
 pkgs/by-name/ba/bazarr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 2ef6fec81732..fa97f688597d 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -12,13 +12,13 @@
 }:
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "bazarr";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "morpheus65535";
     repo = "bazarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m9429gSt9xrA3N9w6eIBtHmQWOZDiRKIsu52fusQutU=";
+    hash = "sha256-5bhNbLfuL1wzraO3UypRRstC1+ULTaFVNJC++Qov6AE=";
   };
 
   dependencies = with python313Packages; [
@@ -76,7 +76,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
 
       nodejs = nodejs_24;
 
-      npmDepsHash = "sha256-82hLGQBuymU7DhDn+aYQIay1cVR+d4E3nU+ZNhJ8xJ0=";
+      npmDepsHash = "sha256-uvUXk5+/WOfFRuBnC/SQOkau+0uIkJ4OTofMXckmwzw=";
 
       nativeBuildInputs = [ dart-sass ];
 
