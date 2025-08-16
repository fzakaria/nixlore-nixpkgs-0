From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] burpsuite: 2025.8.1 -> 2025.8.2
Date: Sat, 16 Aug 2025 08:03:29 +0000
Message-ID: <434168.patch.bd54b8f46c77@nixpkgs.nixlore.dev>
In-Reply-To: <434168@nixpkgs.nixlore.dev>
References: <434168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434168/commits/bd54b8f46c775f8cae0b6443e6ca715df1055efd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 028ead4ed212..fa2df2637bb7 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2025.8.1";
+  version = "2025.8.2";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-wn6+6aXjlk7wnMP5FFfEqQjahkWbOofV1ESljH4I9Gs=";
+        hash = "sha256-WTIl3HKnZ97TYh6aHdtXx+I/1KLrU3+AwgStiwH6Mrc=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-GqFkDa9zPGVN1J7g6HMmjpx0js5Nuwu/g7SgZN0R6Cg=";
+        hash = "sha256-PUT2X9j+Ng33Zj02o3VstDO4rlWYpdj+j/j4P8AZxvU=";
       };
 
   src = fetchurl {
