From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsgolint: 7.0.2005 -> 7.0.2006
Date: Wed, 11 Nov 2026 12:36:37 +0000
Message-ID: <586695.patch.a5f4c93e836c@nixpkgs.nixlore.dev>
In-Reply-To: <586695@nixpkgs.nixlore.dev>
References: <586695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586695/commits/a5f4c93e836c56137005c8c9ecf95a9e43de9b67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsgolint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsgolint/package.nix b/pkgs/by-name/ts/tsgolint/package.nix
index d6cf58601d00..cf8a2a9fc3c6 100644
--- a/pkgs/by-name/ts/tsgolint/package.nix
+++ b/pkgs/by-name/ts/tsgolint/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tsgolint";
-  version = "7.0.2005";
+  version = "7.0.2006";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "tsgolint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UX6HHR04ehOiTRrcaTcA42vsO9NaYPxg2uZN93xedoM=";
+    hash = "sha256-SxUqe8H8+SVLZrRFiT3LucpTiolajN19CmMKfLZhoEk=";
     fetchSubmodules = true;
   };
 
