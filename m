From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtubeuploader: 1.25.1 -> 1.25.3
Date: Wed, 23 Jul 2025 23:08:08 +0000
Message-ID: <427900.patch.996ee9dc0f62@nixpkgs.nixlore.dev>
In-Reply-To: <427900@nixpkgs.nixlore.dev>
References: <427900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427900/commits/996ee9dc0f62aa9896bf0319d70bdd0926f5c515
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtubeuploader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/youtubeuploader/package.nix b/pkgs/by-name/yo/youtubeuploader/package.nix
index c8063d9fe8fc..29d6aca72f0b 100644
--- a/pkgs/by-name/yo/youtubeuploader/package.nix
+++ b/pkgs/by-name/yo/youtubeuploader/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "youtubeuploader";
-  version = "1.25.1";
+  version = "1.25.3";
 
   src = fetchFromGitHub {
     owner = "porjo";
     repo = "youtubeuploader";
     tag = "v${version}";
-    hash = "sha256-hffi1/+j5u8/7kOaEGcE0iSMWt3nPmNaE2lg0WBu/BM=";
+    hash = "sha256-89vVorUPgutIp+k2YmUrQXs8tF4eLQt5zupKu1BArkw=";
   };
 
   vendorHash = "sha256-wVfJnN9QgF7c2aI3OghfJW9Z6McZ+irgMRSkWvVi1DM=";
