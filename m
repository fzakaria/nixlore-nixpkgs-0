From: "Martin Woods" <weti.sobe@pen-net.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-drivers: 4.16.0 -> 4.17.0
Date: Fri, 31 Oct 2025 14:03:58 +0000
Message-ID: <457250.patch.12012c345a1c@nixpkgs.nixlore.dev>
In-Reply-To: <457250@nixpkgs.nixlore.dev>
References: <457250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457250/commits/12012c345a1cc18c34f552de0e072346a113a5aa
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index db9efc0dc13a..ebf0c5c9555b 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-drivers-${kernel.version}";
-  version = "4.16.0";
+  version = "4.17.0";
 
   src = fetchFromGitLab {
     group = "tuxedocomputers";
     owner = "development/packages";
     repo = "tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NjKhr8wsnoKSFx5kEXVaQ2SQzAX8XG8ENpYKOSMB2yc=";
+    hash = "sha256-HI9bHsMazWX3dhNHPQGwKjDPZIwkr68Wf3Jy1HDwGeU=";
   };
 
   patches = [ ./no-cp-usr.patch ];
