From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] log4j-scan: unstable-2021-12-18 -> .1.1.0
Date: Mon, 25 Aug 2025 13:32:47 +0000
Message-ID: <436784.patch.fd98721982e9@nixpkgs.nixlore.dev>
In-Reply-To: <436784@nixpkgs.nixlore.dev>
References: <436784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436784/commits/fd98721982e9cb328d1f8c40ceec2f5cb7fbf965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/log4j-scan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/log4j-scan/package.nix b/pkgs/by-name/lo/log4j-scan/package.nix
index e8717c32e2fd..d3bc4224ab57 100644
--- a/pkgs/by-name/lo/log4j-scan/package.nix
+++ b/pkgs/by-name/lo/log4j-scan/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "log4j-scan";
-  version = "unstable-2021-12-18";
+  version = ".1.1.0";
   format = "other";
 
   src = fetchFromGitHub {
