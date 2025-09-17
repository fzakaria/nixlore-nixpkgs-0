From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poco: 1.14.1 -> 1.14.2
Date: Wed, 17 Sep 2025 19:08:33 +0000
Message-ID: <443831.patch.0dd2e6e3fc8e@nixpkgs.nixlore.dev>
In-Reply-To: <443831@nixpkgs.nixlore.dev>
References: <443831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443831/commits/0dd2e6e3fc8e2cbbcc4d688f69b33e74539da100
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-6375 (and other issues that do not seem to have
a CVE ID assigned).

Changes:
https://github.com/pocoproject/poco/releases/tag/poco-1.14.2-release
---
 pkgs/by-name/po/poco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 660e2dbe4e42..875003a34284 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -19,12 +19,12 @@
 stdenv.mkDerivation rec {
   pname = "poco";
 
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "pocoproject";
     repo = "poco";
-    hash = "sha256-acq2eja61sH/QHwMPmiDNns2jvXRTk0se/tHj9XRSiU=";
+    hash = "sha256-koREkrfAHWfpqITN5afiXwZg37Wve2Ftx8sr8t2bSV4=";
     rev = "poco-${version}-release";
   };
 
