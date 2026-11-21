From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-11-06 -> 0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 09:33:13 +0000
Message-ID: <591222.patch.ad64bbd5b59a@nixpkgs.nixlore.dev>
In-Reply-To: <591222@nixpkgs.nixlore.dev>
References: <591222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591222/commits/ad64bbd5b59a0fd3a6d4d8111aaa7423be3b1c87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 9d5805b76b4c..b2ed18512c47 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -64,13 +64,13 @@
 }:
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-11-06";
+  version = "0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "3ce1ec6716455897d9f064a279129ca3337af01f";
-    hash = "sha256-8IuypI9F++8TU+UPl+9NiGLvUe62tXLta/bOmkuPA6g=";
+    rev = "9f5530e1bec0e6ad71736c78fbf3acd95b4c1191";
+    hash = "sha256-jtan9bZKqAfIi6JlH9M5MobLbvC8EMnNKsgU1OAh8II=";
     fetchSubmodules = true;
   };
 
