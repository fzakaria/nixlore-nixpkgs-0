From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] crawl: 0.34.1 -> 0.35.0
Date: Sat, 05 Dec 2026 03:13:37 +0000
Message-ID: <597775.patch.d5f933e854f9@nixpkgs.nixlore.dev>
In-Reply-To: <597775@nixpkgs.nixlore.dev>
References: <597775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597775/commits/d5f933e854f97dcd344a32a00e1a38cbac59ce9d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cr/crawl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
index 4369a521388f..eec6d2bdbcdd 100644
--- a/pkgs/by-name/cr/crawl/package.nix
+++ b/pkgs/by-name/cr/crawl/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "crawl${lib.optionalString tileMode "-tiles"}";
-  version = "0.34.1";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "crawl";
     repo = "crawl";
     rev = version;
-    hash = "sha256-exntfZbGEDBwFA8AHhOoBPIXw/MDrHx5oxrxPDixpCc=";
+    hash = "sha256-kk99TplNjeJ6s9E9baA2B3V2nlfJ39ni3GujIZjUTRI=";
   };
 
   # Patch hard-coded paths and remove force library builds
