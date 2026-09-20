From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pomerium: 0.32.7 -> 0.32.8
Date: Sun, 20 Sep 2026 15:09:35 +0000
Message-ID: <565263.patch.bf2e2ad5c92d@nixpkgs.nixlore.dev>
In-Reply-To: <565263@nixpkgs.nixlore.dev>
References: <565263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565263/commits/bf2e2ad5c92d74c0fa294aefb890bb2a72405508
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3b92a4441cd8b943e12a8bcd91c2b04dfaa9a51)
---
 pkgs/by-name/po/pomerium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 194b1c65ef8b..83c43ac31a1c 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -16,12 +16,12 @@ let
     mapAttrsToList
     ;
 
-  version = "0.32.7";
+  version = "0.32.8";
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "pomerium";
     rev = "v${version}";
-    hash = "sha256-JPRyLQzQmC3EiIp+rOMx24JVneFUN7ovC2eYrKxf3ik=";
+    hash = "sha256-Kqv3wbqiOnqEQiaz0J2P8Y2TToX5WiuKCZCbsl1bopM=";
   };
   vendorHash = "sha256-ST33a/YNJiE70ORWNxS9gFNfHcNGGiQhOpUwqgbEJiQ=";
 
