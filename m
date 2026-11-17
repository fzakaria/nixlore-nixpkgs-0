From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agorakit: 1.11.4 -> 1.12
Date: Tue, 17 Nov 2026 11:22:40 +0000
Message-ID: <589469.patch.36d66ec58e29@nixpkgs.nixlore.dev>
In-Reply-To: <589469@nixpkgs.nixlore.dev>
References: <589469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589469/commits/36d66ec58e291151383129a014d7a1595c4028ac
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ag/agorakit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index e0ed13ffb077..1486b1cd7c82 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -9,13 +9,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
-  version = "1.11.4";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "agorakit";
     repo = "agorakit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-1OLH65Hp9bmhqPFjU8K5xmMyWzqScjJDcuqpfZHQoSw=";
+    sha256 = "sha256-ymVYm549sqxpteBw1OnQ+59lDhVnJzA5U2BoQnbeXbI=";
   };
 
   installPhase = ''
@@ -28,7 +28,7 @@ php.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-iwVmxsadA/HrNbJcsB1q21BINSSwPrBiwE3ztw/smvo=";
+  vendorHash = "sha256-lagv6XMi6Qn5OC2bSEkAQyQgbzcMjLTpJljtiiAtLQo=";
   composerStrictValidation = false;
 
   passthru = {
