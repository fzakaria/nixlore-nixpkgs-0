From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wcwidth: update hash for re-tagged 0.9.2
Date: Mon, 05 Oct 2026 14:14:11 +0000
Message-ID: <570525.patch.38c3b0277427@nixpkgs.nixlore.dev>
In-Reply-To: <570525@nixpkgs.nixlore.dev>
References: <570525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570525/commits/38c3b0277427cac324fcf6e589cd7fc4c821f71d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved the 0.9.2 tag from b770e71 ("stamp 0.9.2, remove minor
change") to f1793ab ("wrap() should omit an empty line as output") after
the bump in bc640ae508564 was merged. The GitHub release and PyPI upload
were made from the new tag target, so follow it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/wcwidth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wcwidth/default.nix b/pkgs/development/python-modules/wcwidth/default.nix
index a322354c5835..76dd49c249f0 100644
--- a/pkgs/development/python-modules/wcwidth/default.nix
+++ b/pkgs/development/python-modules/wcwidth/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jquast";
     repo = "wcwidth";
     tag = finalAttrs.version;
-    hash = "sha256-rOT2cJDgzKSvx6iLXzBvtcttg8B7cUKBDQma14adCE4=";
+    hash = "sha256-uztBkFbXnDNzOdQ5sd6S0yi8s3o+eLgvDXAFcTkHUvo=";
   };
 
   build-system = [ setuptools ];
