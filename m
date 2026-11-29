From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agorakit: 1.12 -> 1.13
Date: Sun, 29 Nov 2026 11:39:34 +0000
Message-ID: <594994.patch.0ce6599287e3@nixpkgs.nixlore.dev>
In-Reply-To: <594994@nixpkgs.nixlore.dev>
References: <594994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594994/commits/0ce6599287e3ded043647aac2234916aed02a0bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebca3e4dbf96ba7d137575ae706566b009c2d01f)
---
 pkgs/by-name/ag/agorakit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index 1486b1cd7c82..04d839c6f740 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -9,13 +9,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
-  version = "1.12";
+  version = "1.13";
 
   src = fetchFromGitHub {
     owner = "agorakit";
     repo = "agorakit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-ymVYm549sqxpteBw1OnQ+59lDhVnJzA5U2BoQnbeXbI=";
+    sha256 = "sha256-B4BZ81ThtQodXNr24hma4j9pWGQH0IDLKcpRwZSe03E=";
   };
 
   installPhase = ''
@@ -28,7 +28,7 @@ php.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-lagv6XMi6Qn5OC2bSEkAQyQgbzcMjLTpJljtiiAtLQo=";
+  vendorHash = "sha256-u9arZcSb66TfQP6/qtTXz/8baVH7SsK0MusmgB7ZrN8=";
   composerStrictValidation = false;
 
   passthru = {
