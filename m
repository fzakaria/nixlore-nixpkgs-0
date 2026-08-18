From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapzap: 7.4 -> 7.4.2
Date: Tue, 18 Aug 2026 18:58:27 +0000
Message-ID: <554020.patch.7ba211b16258@nixpkgs.nixlore.dev>
In-Reply-To: <554020@nixpkgs.nixlore.dev>
References: <554020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554020/commits/7ba211b16258dc0ea98a0e6d93f1cbba14d5dddb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 78ed6e67013c..54e6601baebe 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -25,14 +25,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
-  version = "7.4";
+  version = "7.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = finalAttrs.version;
-    hash = "sha256-ERxMgNz5g9ozp/0CrHBMQnaaQi+OOG2AppCgNNpiMQg=";
+    hash = "sha256-8qyMUNFngWJtbyUOB6tRhXvUnZDq/yaLgM6OWdiuzxw=";
   };
 
   nativeBuildInputs = [
