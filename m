From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit-cli: 2.19.2 -> 2.19.4
Date: Tue, 10 Nov 2026 02:37:36 +0000
Message-ID: <585877.patch.c0c2fc5bee66@nixpkgs.nixlore.dev>
In-Reply-To: <585877@nixpkgs.nixlore.dev>
References: <585877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585877/commits/c0c2fc5bee66ef4df4b111ad56991ad1b6420253
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index 7a3433692b4c..afa422bb1528 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit-cli";
-  version = "2.19.2";
+  version = "2.19.4";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "livekit";
     repo = "livekit-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y2AgSgwgYXqtGPuFa+RFS2AQ6pOq5a/T0OYQidDQg18=";
+    hash = "sha256-H0/Vkho2GZAPcmm1tUgU64COwVkz5dZc7EWblKAj8/A=";
   };
 
-  vendorHash = "sha256-DbCoCQ6RvlTeKEAtupLXEAdSjXrzNis8F2banCNECWU=";
+  vendorHash = "sha256-suW8ac+OdzKbywBapfdUbsPtL3qKFwMIDGTY/CM7a/0=";
 
   # Use nixpkgs portaudio package + pkg-config rather than relying on a vendored
   # git submodule, similar to the homebrew solution
