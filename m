From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xk6: 1.4.14 -> 1.4.15
Date: Mon, 26 Oct 2026 05:24:25 +0000
Message-ID: <579092.patch.4fb282f78203@nixpkgs.nixlore.dev>
In-Reply-To: <579092@nixpkgs.nixlore.dev>
References: <579092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579092/commits/4fb282f782033228827b64148981a0d8376d036f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xk6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
index e7982fdfaa09..bc1dfed128d0 100644
--- a/pkgs/by-name/xk/xk6/package.nix
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "xk6";
-  version = "1.4.14";
+  version = "1.4.15";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "xk6";
     tag = "v${version}";
-    hash = "sha256-sA3b1EUczciQV9jrVR2YkjuW0i1LOIHctLJWK2q8po0=";
+    hash = "sha256-auo/S9K98Ij+8dkTaI56bbDIXuiF5sQkq6BKysa77wQ=";
   };
 
   vendorHash = null;
