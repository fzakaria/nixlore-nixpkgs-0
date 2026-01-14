From: =?utf-8?q?Jean-Fran=C3=A7ois_Dessureault?= <jfdess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect: 9.12-unstable-2025-01-14 -> 9.12-unstable-2025-11-03
Date: Wed, 14 Jan 2026 04:39:32 +0000
Message-ID: <479930.patch.fb6ddd5cc8df@nixpkgs.nixlore.dev>
In-Reply-To: <479930@nixpkgs.nixlore.dev>
References: <479930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479930/commits/fb6ddd5cc8dfa95428c560196b97a0dc5e29a5a6
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.infradead.org/openconnect/changelog.html
Fixes compatibility with newer Cisco servers (e4d2ee61)
---
 pkgs/tools/networking/openconnect/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index 0e465f4f109f..80409477f9bf 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -7,12 +7,12 @@ let
 in
 rec {
   openconnect = common {
-    version = "9.12-unstable-2025-01-14";
+    version = "9.12-unstable-2025-11-03";
     src = fetchFromGitLab {
       owner = "openconnect";
       repo = "openconnect";
-      rev = "f17fe20d337b400b476a73326de642a9f63b59c8";
-      hash = "sha256-OBEojqOf7cmGtDa9ToPaJUHrmBhq19/CyZ5agbP7WUw=";
+      rev = "0dcdff87db65daf692dc323732831391d595d98d";
+      hash = "sha256-AvowUEDkXvR+QkhJbZU759fZjIqj/mO8HjP2Ka3lH1U=";
     };
   };
 
