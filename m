From: "samuelskovbakke" <samuel@skovbakke.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetch: 2.1.0 -> 2.3.0
Date: Fri, 21 Aug 2026 19:32:43 +0000
Message-ID: <555176.patch.3462b914bed3@nixpkgs.nixlore.dev>
In-Reply-To: <555176@nixpkgs.nixlore.dev>
References: <555176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555176/commits/3462b914bed3ffe71e18ff35424f46c868449be1
X-GitHub-Login: samuelskovbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fetch/package.nix b/pkgs/by-name/fe/fetch/package.nix
index e2b5d2a038f4..5d286d805c47 100644
--- a/pkgs/by-name/fe/fetch/package.nix
+++ b/pkgs/by-name/fe/fetch/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fetch";
-  version = "2.1.0";
+  version = "2.3.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "areofyl";
     repo = "fetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9ixx7XJcY4ktcN/lUfjvFljvHIEO2ktOebeGgL0ulHg=";
+    hash = "sha256-YEHvV07d02SzYO+lGT0Q+NkVoQNqxapBZfh44NOf/cw=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       samuelskovbakke
     ];
     mainProgram = "fetch";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
