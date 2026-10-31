From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixt: 2.9.3 -> 2.9.4
Date: Sat, 31 Oct 2026 08:40:56 +0000
Message-ID: <581305.patch.7bb55aa45013@nixpkgs.nixlore.dev>
In-Reply-To: <581305@nixpkgs.nixlore.dev>
References: <581305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581305/commits/7bb55aa450130d97a6cfb587ec012c351cf4d5dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/nixd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 78bc5e96fcfe..96264a2c41d5 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -25,13 +25,13 @@
 let
   nixComponents = nixVersions.latest.libs;
   common = rec {
-    version = "2.9.3";
+    version = "2.9.4";
 
     src = fetchFromGitHub {
       owner = "nix-community";
       repo = "nixd";
       tag = version;
-      hash = "sha256-ud2XcAxUUYenNrGyrh4B9LrDcMZ6eJfPkL60lDcanDI=";
+      hash = "sha256-iBoajmSfgWQ7dJGrL8I2qgK+TsS1lDTnGSTo/qwsfbc=";
     };
 
     nativeBuildInputs = [
