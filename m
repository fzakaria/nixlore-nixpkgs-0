From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2026-02-10 -> 0-unstable-2026-03-26
Date: Thu, 02 Apr 2026 19:42:31 +0000
Message-ID: <506106.patch.8909d65e2b9e@nixpkgs.nixlore.dev>
In-Reply-To: <506106@nixpkgs.nixlore.dev>
References: <506106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506106/commits/8909d65e2b9e12c56bd1b44bf9b616dda21f678b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index 9c98d28e5572..7f4f4d885785 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2026-02-10";
+  version = "0-unstable-2026-03-26";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "b62fd896b91b2cebc0cbefa1954e983e4c4531e1";
-    hash = "sha256-LLcAY3KmNO+ffiWGj4HMuLwgL98CXbxIehuzIetL+RM=";
+    rev = "fadfc96def35ea95e7f2bd9952256d4db1d80d91";
+    hash = "sha256-t+7QUORMlRCA1lLhekPrR3ag7hmX++DrSOBQunTMLFM=";
   };
 
-  vendorHash = "sha256-8drlCBy+KROyqXzm/c+HBe/bMVOyvwRoLHxOApJhMfo=";
+  vendorHash = "sha256-Ejw5f5ulEcLHm4WYKatwA7FZ9lfdqZTOE3SdkaK6jYE=";
 
   ldflags = [
     "-s"
