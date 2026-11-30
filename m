From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyparty: 1.20.26 -> 1.20.28
Date: Mon, 30 Nov 2026 22:49:05 +0000
Message-ID: <595832.patch.3732d40f5756@nixpkgs.nixlore.dev>
In-Reply-To: <595832@nixpkgs.nixlore.dev>
References: <595832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595832/commits/3732d40f5756a1b5024cafcaf2a6c30c4d136860
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 30b72f1cbdc6..746a71146469 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -71,11 +71,11 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "copyparty${nameSuffix}";
-  version = "1.20.26";
+  version = "1.20.28";
 
   src = fetchurl {
     url = "https://github.com/9001/copyparty/releases/download/v${version}/copyparty-${version}.tar.gz";
-    hash = "sha256-rH6gW96NQxsyzC/2GPJ1Tka9lnvxDeqmZU2smkSab/k=";
+    hash = "sha256-0CidlUsY8DP3+SQCIegf3Kktix4aqdb+btbA/wt2K28=";
   };
 
   pyproject = true;
