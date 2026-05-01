From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deployer: 7.5.12 -> 8.0.0
Date: Fri, 01 May 2026 05:38:43 +0000
Message-ID: <515306.patch.0f6d1329c87e@nixpkgs.nixlore.dev>
In-Reply-To: <515306@nixpkgs.nixlore.dev>
References: <515306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515306/commits/0f6d1329c87e47ad78e658c00922988f4ac1300f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deployer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deployer/package.nix b/pkgs/by-name/de/deployer/package.nix
index 38ebd1490915..9d38e37ed606 100644
--- a/pkgs/by-name/de/deployer/package.nix
+++ b/pkgs/by-name/de/deployer/package.nix
@@ -6,7 +6,7 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "deployer";
-  version = "7.5.12";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "deployphp";
@@ -15,7 +15,7 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-wtkixHexsJNKsLnnlHssh0IzxwWYMPKDcaf/D0zUNKk=";
   };
 
-  vendorHash = "sha256-sgWPZw5HiXd7c45I0f5qnw4l2HwgLaTJwzmXw8140kk=";
+  vendorHash = "sha256-Hw7Whjg48g9Lhhkp4gvSSZMIRLBBLCclmOANiaap9x8=";
 
   meta = {
     changelog = "https://github.com/deployphp/deployer/releases/tag/v${finalAttrs.version}";
