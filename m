From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agorakit: 1.11 -> 1.12
Date: Tue, 17 Nov 2026 02:55:42 +0000
Message-ID: <589290.patch.ad2a39d0550e@nixpkgs.nixlore.dev>
In-Reply-To: <589290@nixpkgs.nixlore.dev>
References: <589290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589290/commits/ad2a39d0550e3d8fed0fa10641e3b94a0376925a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agorakit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index b97d5a7b1660..379868846bae 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -8,13 +8,13 @@
 
 php83.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
-  version = "1.11";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "agorakit";
     repo = "agorakit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-YCHszRi+atEkaM9bHncpRtQsuiS6P22yKSqYzXq8flk=";
+    sha256 = "sha256-ymVYm549sqxpteBw1OnQ+59lDhVnJzA5U2BoQnbeXbI=";
   };
 
   installPhase = ''
@@ -27,7 +27,7 @@ php83.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-3Kxuvmb3eZN3ChW59b5rITgCe4NqPHIBHau1PBmxPis=";
+  vendorHash = "sha256-lagv6XMi6Qn5OC2bSEkAQyQgbzcMjLTpJljtiiAtLQo=";
   composerStrictValidation = false;
 
   passthru.updateScript = nix-update-script { };
