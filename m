From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbs: 3.3.1 -> 3.4.0
Date: Tue, 24 Nov 2026 00:51:12 +0000
Message-ID: <592366.patch.69a99270e41f@nixpkgs.nixlore.dev>
In-Reply-To: <592366@nixpkgs.nixlore.dev>
References: <592366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592366/commits/69a99270e41fc1c5f1e82fdbac6f4dc97cec72d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbs/package.nix b/pkgs/by-name/qb/qbs/package.nix
index 5151f71603e5..10d130b876f8 100644
--- a/pkgs/by-name/qb/qbs/package.nix
+++ b/pkgs/by-name/qb/qbs/package.nix
@@ -9,12 +9,12 @@
 stdenv.mkDerivation rec {
   pname = "qbs";
 
-  version = "3.3.1";
+  version = "3.4.0";
 
   src = fetchgit {
     url = "https://code.qt.io/qbs/qbs.git";
     tag = "v${version}";
-    sha256 = "sha256-1W7+CZt1mtx8RdcZxhEhgi6+4/SPQAjic8yYXckBuJg=";
+    sha256 = "sha256-UNwKu1Z9Z6JsV0l/zayzHSyY1A/oBOJ18i2rxPlsUf0=";
   };
 
   dontWrapQtApps = true;
