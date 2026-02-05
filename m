From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slackdump: 3.1.11 -> 3.1.13
Date: Thu, 05 Feb 2026 13:15:34 +0000
Message-ID: <487230.patch.9f5b473401d6@nixpkgs.nixlore.dev>
In-Reply-To: <487230@nixpkgs.nixlore.dev>
References: <487230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487230/commits/9f5b473401d6b8a55beedd596373c6228f34335e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slackdump/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
index b65d08195a18..0dd0f3f80ec3 100644
--- a/pkgs/by-name/sl/slackdump/package.nix
+++ b/pkgs/by-name/sl/slackdump/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "slackdump";
-  version = "3.1.11";
+  version = "3.1.13";
 
   src = fetchFromGitHub {
     owner = "rusq";
     repo = "slackdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p9d7BGWNssOwYERwWs8jer/um+wMLkMwvQcOg1pJ2eg=";
+    hash = "sha256-TUtDeOaSdLq9wSUz0aoEUPMWVRxWRVQFWGm9q5CVR8c=";
   };
 
   nativeCheckInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.IOKitTools;
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
       "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
     ];
 
-  vendorHash = "sha256-ny+cIpmMqRbrMT65GCpVRTWlxVEcKS6D+roO+Qbq47U=";
+  vendorHash = "sha256-57L4l54AzRYCw0Ge4QZ1queDAQPiXj75/JKpsUJHeFQ=";
 
   __darwinAllowLocalNetworking = true;
 
