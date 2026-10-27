From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktor-cli: 0.5.0 -> 0.5.1
Date: Tue, 27 Oct 2026 16:19:33 +0000
Message-ID: <579695.patch.5e8af6afece3@nixpkgs.nixlore.dev>
In-Reply-To: <579695@nixpkgs.nixlore.dev>
References: <579695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579695/commits/5e8af6afece3f761e8286c594bac1d4bc9c8960a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktor-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
index d4cda368236b..dc33f0e6303a 100644
--- a/pkgs/by-name/kt/ktor-cli/package.nix
+++ b/pkgs/by-name/kt/ktor-cli/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ktor-cli";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "ktorio";
     repo = "ktor-cli";
     tag = finalAttrs.version;
-    hash = "sha256-DZEEaTz55vIBU8Byl51cEWgXu2Wjmctz/9XBAKX8VKY=";
+    hash = "sha256-okw/h/q+7t1WFKjsVej3aChaLf9PC1ovKcwRYDSODz0=";
   };
 
   subPackages = "cmd/ktor";
