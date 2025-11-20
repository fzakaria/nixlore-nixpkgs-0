From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] althttpd: unstable-2023-08-12 -> 0-unstable-2023-08-12
Date: Thu, 20 Nov 2025 20:51:03 +0000
Message-ID: <463552.patch.ad7e2f0b135f@nixpkgs.nixlore.dev>
In-Reply-To: <463552@nixpkgs.nixlore.dev>
References: <463552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463552/commits/ad7e2f0b135fd24e143b038233ac3e24ca4b81ec
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index 2dd7f0439dcb..ecabafa8cfcb 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "unstable-2023-08-12";
+  version = "0-unstable-2023-08-12";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
