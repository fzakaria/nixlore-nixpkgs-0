From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altermime: set license to sendmail
Date: Thu, 23 Apr 2026 12:58:39 +0000
Message-ID: <512772.patch.a90b198644e4@nixpkgs.nixlore.dev>
In-Reply-To: <512772@nixpkgs.nixlore.dev>
References: <512772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512772/commits/a90b198644e42d3974216cbd3c453f80e7c17bfd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

altermime uses the sendmail license
---
 pkgs/by-name/al/altermime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/altermime/package.nix b/pkgs/by-name/al/altermime/package.nix
index 67b4e2382d39..02bf3fd7c373 100644
--- a/pkgs/by-name/al/altermime/package.nix
+++ b/pkgs/by-name/al/altermime/package.nix
@@ -32,7 +32,7 @@ gccStdenv.mkDerivation rec {
     description = "MIME alteration tool";
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.all;
-    license.fullName = "alterMIME LICENSE";
+    license = lib.licenses.sendmail;
     downloadPage = "https://pldaniels.com/altermime/";
     mainProgram = "altermime";
   };
