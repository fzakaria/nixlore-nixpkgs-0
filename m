From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cssselect2: add friedow to maintainers
Date: Tue, 01 Dec 2026 08:38:01 +0000
Message-ID: <596014.patch.af05309f8dad@nixpkgs.nixlore.dev>
In-Reply-To: <596014@nixpkgs.nixlore.dev>
References: <596014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596014/commits/af05309f8dad99b5169fe154a69dc628f6c04c8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfd43c917d07bc71894986672188e087f65defcb)
---
 pkgs/development/python-modules/cssselect2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cssselect2/default.nix b/pkgs/development/python-modules/cssselect2/default.nix
index 1733b36bca3b..27c8c0201064 100644
--- a/pkgs/development/python-modules/cssselect2/default.nix
+++ b/pkgs/development/python-modules/cssselect2/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Kozea/cssselect2";
     changelog = "https://github.com/Kozea/cssselect2/releases/tag/${version}";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ friedow ];
   };
 }
