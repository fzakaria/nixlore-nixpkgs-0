From: "Dr Serge" <git@random.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud: 33.0.0 --> 33.0.1
Date: Fri, 27 Mar 2026 12:37:23 +0000
Message-ID: <504087.patch.56ba56a772f8@nixpkgs.nixlore.dev>
In-Reply-To: <504087@nixpkgs.nixlore.dev>
References: <504087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504087/commits/56ba56a772f8e9c3304084207978ca2e119f12f4
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 6b21667d761d..674afc1ab474 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -59,8 +59,8 @@ in
   };
 
   nextcloud33 = generic {
-    version = "33.0.0";
-    hash = "sha256-b3cwkCJpyHn58q1KoKInyxa1QI7kbwk/aL0yYz90Gr8=";
+    version = "33.0.1";
+    hash = "sha256-0D8V3p36Zq1zjjfFDnek8BfCaAzcuYQlwg2rQwjQ+Ms=";
     packages = nextcloud33Packages;
   };
 
