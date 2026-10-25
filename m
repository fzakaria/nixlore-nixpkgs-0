From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slackdump: 4.5.0 -> 4.5.4
Date: Sun, 25 Oct 2026 16:47:38 +0000
Message-ID: <578890.patch.62aee13055f6@nixpkgs.nixlore.dev>
In-Reply-To: <578890@nixpkgs.nixlore.dev>
References: <578890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578890/commits/62aee13055f6b26bd55282f04cb981e496ba0176
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slackdump/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
index 2c46138c8a88..6e8f63de21dd 100644
--- a/pkgs/by-name/sl/slackdump/package.nix
+++ b/pkgs/by-name/sl/slackdump/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "slackdump";
-  version = "4.5.0";
+  version = "4.5.4";
 
   src = fetchFromGitHub {
     owner = "rusq";
     repo = "slackdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yRxaBbqVFZbDN6H8v8OPh/alE3+L8d6r4rO6ZHLxroM=";
+    hash = "sha256-JvwTUkz0ly2sa1ScmJfbmeMWxwLPvBzIb/7NRZfvM74=";
   };
 
   nativeCheckInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.IOKitTools;
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
       "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
     ];
 
-  vendorHash = "sha256-XMFt4YimRYgjHG1yhVIsRPkvVhRZ8QMTIPVdk884hkk=";
+  vendorHash = "sha256-YrSC5p7f4Ihhk5Xt5lKD6buVqlqR4mIfwlRTomDrNv4=";
 
   __darwinAllowLocalNetworking = true;
 
