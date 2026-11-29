From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: 34.9.1 -> 34.9.2
Date: Sun, 29 Nov 2026 05:22:36 +0000
Message-ID: <594891.patch.0596cd2823a5@nixpkgs.nixlore.dev>
In-Reply-To: <594891@nixpkgs.nixlore.dev>
References: <594891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594891/commits/0596cd2823a5d2153c0c159de6a084f50abdbec0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iosevka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index ef8d1be30b1d..9b5fdca8c7bb 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -59,16 +59,16 @@ assert (extraParameters != null) -> set != null;
 
 buildNpmPackage rec {
   pname = "Iosevka${toString set}";
-  version = "34.9.1";
+  version = "34.9.2";
 
   src = fetchFromGitHub {
     owner = "be5invis";
     repo = "iosevka";
     tag = "v${version}";
-    hash = "sha256-JMWmgWLH2Hlq52Gw8IYUV3scV714ZvaAD9Jlhv6Hb38=";
+    hash = "sha256-/wT9TH212ytHM8nntUc9Hh+jMPtaA0WbFdavlFvH/s0=";
   };
 
-  npmDepsHash = "sha256-GbMEJgQZrAfh/UrWXlrOBWjSu7zGqtgQL6YZ77qy9m8=";
+  npmDepsHash = "sha256-s5LRnu0uf3A5regz69utkA0rn8ntA0TM594r/1ZCuwo=";
   nodejs = nodejs_latest;
 
   nativeBuildInputs = [
