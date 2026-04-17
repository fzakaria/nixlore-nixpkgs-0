From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmark3: 4.21128 -> 4.21611
Date: Fri, 17 Apr 2026 15:31:51 +0000
Message-ID: <510946.patch.2eb6b5caf443@nixpkgs.nixlore.dev>
In-Reply-To: <510946@nixpkgs.nixlore.dev>
References: <510946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510946/commits/2eb6b5caf4438473c6396af3eeb2cdb052fbaa53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/proxmark3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/proxmark3/default.nix b/pkgs/tools/security/proxmark3/default.nix
index 2c0ac5017148..06ff6fd9965e 100644
--- a/pkgs/tools/security/proxmark3/default.nix
+++ b/pkgs/tools/security/proxmark3/default.nix
@@ -31,13 +31,13 @@
 assert withBlueshark -> stdenv.hostPlatform.isLinux;
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxmark3";
-  version = "4.21128";
+  version = "4.21611";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "proxmark3";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KlSYbYEdLVsQCbRilqolGewH5ra9QXOHVgYk34aCous=";
+    hash = "sha256-H7oaXx4wAr6CtOyNaMupMC3CHbOEL04FGo7vPqfuJlM=";
   };
 
   postPatch = ''
