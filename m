From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crawlTiles: 0.34.1 -> 0.35.0
Date: Fri, 04 Dec 2026 01:06:36 +0000
Message-ID: <597287.patch.c2fb7f014b53@nixpkgs.nixlore.dev>
In-Reply-To: <597287@nixpkgs.nixlore.dev>
References: <597287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597287/commits/c2fb7f014b53b2e5221bb2418d7d5629598a08b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
