From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghorg: 1.11.16 -> 1.11.18
Date: Sat, 31 Oct 2026 15:59:02 +0000
Message-ID: <581455.patch.ed4475efc4bf@nixpkgs.nixlore.dev>
In-Reply-To: <581455@nixpkgs.nixlore.dev>
References: <581455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581455/commits/ed4475efc4bf5203ac4b7e420a7c19ce8449f93c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghorg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghorg/package.nix b/pkgs/by-name/gh/ghorg/package.nix
index 6fa76428045d..2f8963f25b47 100644
--- a/pkgs/by-name/gh/ghorg/package.nix
+++ b/pkgs/by-name/gh/ghorg/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghorg";
-  version = "1.11.16";
+  version = "1.11.18";
 
   src = fetchFromGitHub {
     owner = "gabrie30";
     repo = "ghorg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gjEwl1MbITsXY6lSd18hJYOoZGYi6k4APiHeSdmnQYQ=";
+    hash = "sha256-509dOVBZGsIfeJQI7lQKjj4+C+dma9rlh9lMHzMiOck=";
   };
 
   doCheck = false;
