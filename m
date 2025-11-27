From: "Xelden" <anpiz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abctl: 0.29.0 -> 0.30.3
Date: Thu, 27 Nov 2025 00:04:20 +0000
Message-ID: <465431.patch.4a5297350ac3@nixpkgs.nixlore.dev>
In-Reply-To: <465431@nixpkgs.nixlore.dev>
References: <465431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465431/commits/4a5297350ac3b8a5f864be42bdaee99b52b02168
X-GitHub-Login: Xelden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abctl/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ab/abctl/package.nix b/pkgs/by-name/ab/abctl/package.nix
index db9ebd426a55..baf52c3163ce 100644
--- a/pkgs/by-name/ab/abctl/package.nix
+++ b/pkgs/by-name/ab/abctl/package.nix
@@ -8,22 +8,20 @@
 
 buildGoModule rec {
   pname = "abctl";
-  version = "0.29.0";
+  version = "0.30.3";
 
   src = fetchFromGitHub {
     owner = "airbytehq";
     repo = "abctl";
     tag = "v${version}";
-    hash = "sha256-tb0KBATOitgFN49gJVrctxPKjrFY7w6AdBa2AN+scBU=";
+    hash = "sha256-pQvLFfj7/uZQUqtWAsTcw2RQ3KHFuoQCBP3lBvb2LTs=";
   };
 
   checkFlags =
     let
       skippedTests = [
         # network access
-        "TestManifestCmd"
-        "TestManifestCmd_Enterprise"
-        "TestManifestCmd_Nightly"
+        "TestResolveChartReference"
         # docker
         "TestValues_BadYaml"
         "TestInvalidHostFlag_IpAddr"
