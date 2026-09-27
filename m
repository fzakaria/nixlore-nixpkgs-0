From: "Zaechus" <zaechus@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dosbox-staging: 0.83.0 -> 0.83.1
Date: Sun, 27 Sep 2026 03:16:15 +0000
Message-ID: <567324.patch.0ef555da8d12@nixpkgs.nixlore.dev>
In-Reply-To: <567324@nixpkgs.nixlore.dev>
References: <567324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567324/commits/0ef555da8d124cf4b5df972e1dd1a451f4d28b77
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-staging/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index 185b47452687..83aff9a75f32 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -35,14 +35,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosbox-staging";
-  version = "0.83.0";
-  shortRev = "7b40053";
+  version = "0.83.1";
+  shortRev = "15cff04";
 
   src = fetchFromGitHub {
     owner = "dosbox-staging";
     repo = "dosbox-staging";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pDAJVuuOI0VktLFw+JGvoKWgxzRywmXoCo2JJlN0Ul8=";
+    hash = "sha256-U5IxgihLQzO/qwUZyFQZV/OTJ1qkyzJxAFWIi4Iu1wk=";
   };
 
   strictDeps = true;
