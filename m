From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit-cli: 2.19.4 -> 2.20.1
Date: Sun, 22 Nov 2026 04:42:50 +0000
Message-ID: <591587.patch.8a1762ab303d@nixpkgs.nixlore.dev>
In-Reply-To: <591587@nixpkgs.nixlore.dev>
References: <591587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591587/commits/8a1762ab303d95f6fa4309ccf356360fc9f90a63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index afa422bb1528..bd11a3054029 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit-cli";
-  version = "2.19.4";
+  version = "2.20.1";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "livekit";
     repo = "livekit-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H0/Vkho2GZAPcmm1tUgU64COwVkz5dZc7EWblKAj8/A=";
+    hash = "sha256-HATj3E076SjE0kWd+r0o8ofCMyKr0uLgjoeXDoEnzkg=";
   };
 
-  vendorHash = "sha256-suW8ac+OdzKbywBapfdUbsPtL3qKFwMIDGTY/CM7a/0=";
+  vendorHash = "sha256-loAEm6RwI/ea2W8OTAVJwFs43G+aTIOidhZtgTAuLQg=";
 
   # Use nixpkgs portaudio package + pkg-config rather than relying on a vendored
   # git submodule, similar to the homebrew solution
