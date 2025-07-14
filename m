From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.12 -> 1.14.13
Date: Mon, 14 Jul 2025 12:21:58 +0000
Message-ID: <425078.patch.beeeaec4c67b@nixpkgs.nixlore.dev>
In-Reply-To: <425078@nixpkgs.nixlore.dev>
References: <425078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425078/commits/beeeaec4c67b9db486e48e8efc13c4208870c7f1
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.pcloud.com/release-notes/linux.html

- Bug fixing & stability improvements.
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index fde6306795db..17d8a4f3789e 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,13 +39,13 @@
 
 let
   pname = "pcloud";
-  version = "1.14.12";
-  code = "XZcIVb5ZhHzMumagTOBxWWhbjhyv0bN7oPKk";
+  version = "1.14.13";
+  code = "XZevXB5ZOmw7nYNHSdpci0bD848nbhyClpf7";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-SwwaMGORtgW7tzkaZY4hyR001Rw7qRDlMyzdBbC1nUQ=";
+    hash = "sha256-luyFMLNdbogaNF/4y9fZbZ1eBFPmyF2q/Xb1EfsSPz0=";
   };
 
   appimageContents = appimageTools.extractType2 {
