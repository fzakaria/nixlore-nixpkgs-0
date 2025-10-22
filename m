From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jhentai: 8.0.10+299 -> 8.0.10+302
Date: Wed, 22 Oct 2025 19:44:59 +0000
Message-ID: <454657.patch.5035a4c8f090@nixpkgs.nixlore.dev>
In-Reply-To: <454657@nixpkgs.nixlore.dev>
References: <454657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454657/commits/5035a4c8f0905ca9b29fff890a00bbeb2be1d951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index 1f3b613fd990..1c0d4eb1af2d 100644
--- a/pkgs/by-name/jh/jhentai/package.nix
+++ b/pkgs/by-name/jh/jhentai/package.nix
@@ -14,13 +14,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "jhentai";
-  version = "8.0.10+299";
+  version = "8.0.10+302";
 
   src = fetchFromGitHub {
     owner = "jiangtian616";
     repo = "JHenTai";
     tag = "v${version}";
-    hash = "sha256-gRWYwWKGFeEsBUk4zkGYe8eAnJsf1lk6msEWK9bzk6U=";
+    hash = "sha256-ilGmIdLn2oUNBhxAOWeAPW7C21kizUiqna8ZY+hzSFs=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
