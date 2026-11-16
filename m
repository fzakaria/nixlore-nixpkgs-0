From: "Lennart Kolmodin" <kolmodin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] evcc: 0.319.0 -> 0.319.1
Date: Mon, 16 Nov 2026 14:54:25 +0000
Message-ID: <589054.patch.4ab73139b220@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/4ab73139b2203da8d78362ec4f261600164a0cd1
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/evcc-io/evcc/releases/tag/0.319.1
---
 pkgs/by-name/ev/evcc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index afbdfbd07a2e..def6d13c1383 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "0.319.0";
+  version = "0.319.1";
 
   src = fetchFromGitHub {
     owner = "evcc-io";
     repo = "evcc";
     tag = version;
-    hash = "sha256-pNz+TmtqQfbXQsKy3qSbtehL9vP+rUugUAFreDiI1sQ=";
+    hash = "sha256-F0LRzAft48AJVuo2wThH9P3nYMfqJaiwysygy8wW1v0=";
   };
 
   vendorHash = "sha256-kowvyn9fbPUeX8PBALALbbNQSDkk0u+B4crIi2AaLVs=";
