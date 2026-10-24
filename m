From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polonium: 1.2.1 -> 1.2.2
Date: Sat, 24 Oct 2026 02:35:45 +0000
Message-ID: <578140.patch.034dd8f2b2eb@nixpkgs.nixlore.dev>
In-Reply-To: <578140@nixpkgs.nixlore.dev>
References: <578140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578140/commits/034dd8f2b2ebd1619dd44f750c6c293dd43c6b02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polonium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
index ce215d0c9854..3b40593e61d4 100644
--- a/pkgs/by-name/po/polonium/package.nix
+++ b/pkgs/by-name/po/polonium/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "polonium";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "zeroxoneafour";
     repo = "polonium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Y/9+b7BfWnAkDG9HtlxM53gvoqJGsdw6YCnietc/XM=";
+    hash = "sha256-+aAHM8QWbpnryLfV2aNHzWOFSghIPynsEp8m4obaPpU=";
     fetchSubmodules = true;
   };
 
-  npmDepsHash = "sha256-LbLzoP/amLOMrXfjC3O3F0jg+zpxJvrkf0a0nB5mKnA=";
+  npmDepsHash = "sha256-cx+pUUxsdGzmnyTrWTrsYg+SVjGgiwkeZfCjxNwRx64=";
 
   __structuredAttrs = true;
 
