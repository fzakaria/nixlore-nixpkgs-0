From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: 6.10.2+250127 -> 6.15.14+250924
Date: Sat, 04 Oct 2025 12:28:10 +0000
Message-ID: <448525.patch.70fa9f4c42b2@nixpkgs.nixlore.dev>
In-Reply-To: <448525@nixpkgs.nixlore.dev>
References: <448525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448525/commits/70fa9f4c42b23376301b10b64d4dcf0ebe199351
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple security issues are mentionned in the changelog:
```
Fixed issue #20271: [security] Reflected XSS in CSRF token handling
Fixed issue [security]: Export survey/label set resources with limited permissions
Fixed issue #20008: XSS on survey theme description
Fixed issue #19965: Lot of security issue in jspdf
```

Changes:
https://github.com/LimeSurvey/LimeSurvey/blob/6.15.14%2B250924/docs/release_notes.txt
---
 pkgs/by-name/li/limesurvey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index d8b44edb8470..5fad276e4eda 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "6.10.2+250127";
+  version = "6.15.14+250924";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
-    rev = version;
-    hash = "sha256-2ZRN2zbrrGWTXgsPeRWsQbg1qw2vVIAwzUI0LWgCL9g=";
+    tag = version;
+    hash = "sha256-xxK6JEgeBVIj8CGb0qSzwfO1Se9+jMtGB9V3rsc9bBU=";
   };
 
   phpConfig = writeText "config.php" ''
