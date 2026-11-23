From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotagents: 3.4.0 -> 3.5.0
Date: Mon, 23 Nov 2026 09:48:16 +0000
Message-ID: <592047.patch.7e9641825c42@nixpkgs.nixlore.dev>
In-Reply-To: <592047@nixpkgs.nixlore.dev>
References: <592047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592047/commits/7e9641825c423626fa7a94c4e4221e7b5ff6ad85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotagents/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotagents/package.nix b/pkgs/by-name/do/dotagents/package.nix
index c00eeea9657d..2c2b32b015cb 100644
--- a/pkgs/by-name/do/dotagents/package.nix
+++ b/pkgs/by-name/do/dotagents/package.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dotagents";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "dotagents";
     tag = finalAttrs.version;
-    hash = "sha256-WJI6DMJarhlg1SdEGrxnuqV5YXUUvGtOnqRT6j9hSwE=";
+    hash = "sha256-VMminahBR40kLu4LQf0poBg+y5IUotsTe8t/DnyNWtg=";
   };
 
   strictDeps = true;
