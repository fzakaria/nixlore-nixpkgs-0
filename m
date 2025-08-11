From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.13 -> 1.14.14
Date: Mon, 11 Aug 2025 14:15:29 +0000
Message-ID: <432815.patch.691cbebe4905@nixpkgs.nixlore.dev>
In-Reply-To: <432815@nixpkgs.nixlore.dev>
References: <432815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432815/commits/691cbebe49050e0429b5adc374b19ece061df988
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
  - https://www.pcloud.com/release-notes/linux.html
  - Bug fixing & stability improvements.
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 17d8a4f3789e..125bb76afcda 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,13 +39,13 @@
 
 let
   pname = "pcloud";
-  version = "1.14.13";
-  code = "XZevXB5ZOmw7nYNHSdpci0bD848nbhyClpf7";
+  version = "1.14.14";
+  code = "XZwGnW5ZrhkOy46busjMNcycWKNcbV5sKHb7";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-luyFMLNdbogaNF/4y9fZbZ1eBFPmyF2q/Xb1EfsSPz0=";
+    hash = "sha256-dWdv3Tvv34oFoolEVk1BHIymQOgHDEeum4fRELjyE/s=";
   };
 
   appimageContents = appimageTools.extractType2 {
