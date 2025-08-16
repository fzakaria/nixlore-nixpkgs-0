From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] burpsuite: 2025.8 -> 2025.8.1
Date: Sat, 16 Aug 2025 08:03:28 +0000
Message-ID: <434168.patch.0f78ada9381d@nixpkgs.nixlore.dev>
In-Reply-To: <434168@nixpkgs.nixlore.dev>
References: <434168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434168/commits/0f78ada9381d6a9ddab7962024bb5a48d5c06cf9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://portswigger.net/burp/releases/professional-community-2025-8-1
---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 5d1399723fce..028ead4ed212 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2025.8";
+  version = "2025.8.1";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-TMzjqPAxRmXMrgzMjOAj4302Oh3KnhDWEkoXfJ84UoA=";
+        hash = "sha256-wn6+6aXjlk7wnMP5FFfEqQjahkWbOofV1ESljH4I9Gs=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-Ftl2l5id0aMXt4cb+I04iV3bZZnULaS06udV0QMSiEI=";
+        hash = "sha256-GqFkDa9zPGVN1J7g6HMmjpx0js5Nuwu/g7SgZN0R6Cg=";
       };
 
   src = fetchurl {
