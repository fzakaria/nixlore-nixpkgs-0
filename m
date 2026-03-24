From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt: 12.0.0 -> 12.1.0
Date: Tue, 24 Mar 2026 16:38:44 +0000
Message-ID: <503097.patch.d0618a00c724@nixpkgs.nixlore.dev>
In-Reply-To: <503097@nixpkgs.nixlore.dev>
References: <503097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503097/commits/d0618a00c724cf32c1450a949f708dc65264cb15
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fmtlib/fmt/releases/tag/12.1.0

Closes #465179

(cherry picked from commit c0d952e0dbf38c6e286c64644c2daf6bb8175f53)
---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 281acff35b35..3b9a89e670f4 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -99,7 +99,7 @@ in
   };
 
   fmt_12 = generic {
-    version = "12.0.0";
-    hash = "sha256-AZDmIeU1HbadC+K0TIAGogvVnxt0oE9U6ocpawIgl6g=";
+    version = "12.1.0";
+    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
   };
 }
