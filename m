From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.goland: 2025.3 -> 2025.3.1
Date: Fri, 09 Jan 2026 01:45:53 +0000
Message-ID: <478257.patch.ef410ff95127@nixpkgs.nixlore.dev>
In-Reply-To: <478257@nixpkgs.nixlore.dev>
References: <478257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478257/commits/ef410ff95127f8554367067b4323c9f895415e6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/goland.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index e2ca7a5502ca..e9ebf44bb7dd 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
@@ -12,20 +12,20 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2025.3.tar.gz";
-      hash = "sha256-YVGFYobqVG64r5rrAldyzua9VxNPRUlKgY6NogqGkcY=";
+      url = "https://download.jetbrains.com/go/goland-2025.3.1.tar.gz";
+      hash = "sha256-FhhHHmKbil4YZ2TdHPQBor2arTui/3j92Jb1Gncn+Uo=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2025.3-aarch64.tar.gz";
-      hash = "sha256-xTDdS8x6B1oEC2SFnss0FCyPwDmWJcWhOuLXqPWXQ0A=";
+      url = "https://download.jetbrains.com/go/goland-2025.3.1-aarch64.tar.gz";
+      hash = "sha256-5lsXviK9nwHogCCwVTkeqIBe1G/ZWDUzD3z7Hyx6y0Y=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2025.3.dmg";
-      hash = "sha256-4d9PELFYx3iHNlWWZiROmUUApA21sIZh4mkTV9Jp2/Q=";
+      url = "https://download.jetbrains.com/go/goland-2025.3.1.dmg";
+      hash = "sha256-QBsP0ar6550uZpj1JEutHSRHMrgfDZI8fZ7sZ7uoulk=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2025.3-aarch64.dmg";
-      hash = "sha256-1O4gtcPfYVHTZtbMmwa5FUmf8MHrEYSqtToBB4kI7Ik=";
+      url = "https://download.jetbrains.com/go/goland-2025.3.1-aarch64.dmg";
+      hash = "sha256-yVmu/WfRsERQkySjCWW3PB4p/XCOAHF8/g6Op1ibsFA=";
     };
   };
   # update-script-end: urls
@@ -39,8 +39,8 @@ in
   product = "Goland";
 
   # update-script-start: version
-  version = "2025.3";
-  buildNumber = "253.28294.337";
+  version = "2025.3.1";
+  buildNumber = "253.29346.255";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
