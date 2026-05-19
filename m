From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaleway-cli: 2.54.0 -> 2.56.0
Date: Tue, 19 May 2026 14:57:35 +0000
Message-ID: <521971.patch.781da64bb43f@nixpkgs.nixlore.dev>
In-Reply-To: <521971@nixpkgs.nixlore.dev>
References: <521971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521971/commits/781da64bb43f92d9fc5b5c22415bd61611927509
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scaleway/scaleway-cli/compare/v2.54.0...v2.56.0
---
 pkgs/by-name/sc/scaleway-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
index 5e34f86fd9ff..a8b78646e407 100644
--- a/pkgs/by-name/sc/scaleway-cli/package.nix
+++ b/pkgs/by-name/sc/scaleway-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo126Module (finalAttrs: {
   pname = "scaleway-cli";
-  version = "2.54.0";
+  version = "2.56.0";
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pmuyCc+hWXiUlqHi1nDS+51SDxUzIqXqs6Td0Bvjh2o=";
+    hash = "sha256-VSjYJUxFHrJwvYTRPSzqoudg57YSyIDW3XQwse23t+I=";
   };
 
-  vendorHash = "sha256-yB2/tHgbR5eJ6VyF49KI6FLyjeoE4om+Ajewofxzbs0=";
+  vendorHash = "sha256-8fp0a5pXzozZkQtUl0oEfhI7i+qqmvDS6XmjOOT/T3g=";
 
   env.CGO_ENABLED = 0;
 
