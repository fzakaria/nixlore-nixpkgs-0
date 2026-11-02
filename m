From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] teamtype: 0.9.2 -> 0.9.3
Date: Mon, 02 Nov 2026 13:12:16 +0000
Message-ID: <582228.patch.105bccc30a9d@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/105bccc30a9ded7e23c1500774cdb18f9c049f1e
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/teamtype/teamtype/releases/tag/v0.9.3
Diff: https://github.com/teamtype/teamtype/compare/v0.9.2...v0.9.3
(cherry picked from commit 9d8f476f9042d0beecfe0392a01879a8d8afb3d4)
---
 pkgs/by-name/te/teamtype/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index 00ed60400419..b9d9c7d0891f 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "teamtype";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "teamtype";
     repo = "teamtype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FsT1ako/3EIPynWuBqCSiwaZtMnsd7ypJnrh+4EDRwM=";
+    hash = "sha256-xuTE9h/4gswm136VeWgaQPqg8SXQSfJNOPY0KbH+7DU=";
   };
 
-  cargoHash = "sha256-gphTpVKbmfYJSUasOCtNgyMKI9JU/if8KcH7Lu3Svjs=";
+  cargoHash = "sha256-18RE2NsEj5hV14n95c/WDOG951pFWZFYqgX22OH8aSo=";
 
   nativeBuildInputs = [
     installShellFiles
