From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xk6: 1.4.15 -> 1.5.1
Date: Wed, 18 Nov 2026 22:35:23 +0000
Message-ID: <590130.patch.0366946f382d@nixpkgs.nixlore.dev>
In-Reply-To: <590130@nixpkgs.nixlore.dev>
References: <590130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590130/commits/0366946f382d3fcd6578ac42c5b22bc1f84a3aa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xk6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
index bc1dfed128d0..352aa200e542 100644
--- a/pkgs/by-name/xk/xk6/package.nix
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "xk6";
-  version = "1.4.15";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "xk6";
     tag = "v${version}";
-    hash = "sha256-auo/S9K98Ij+8dkTaI56bbDIXuiF5sQkq6BKysa77wQ=";
+    hash = "sha256-/SG971KrTlU/jHWl1NKlC336LakO7ZRMZBkKZkMXrP8=";
   };
 
   vendorHash = null;
