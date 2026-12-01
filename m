From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyparty: 1.20.26 -> 1.20.28
Date: Tue, 01 Dec 2026 11:09:07 +0000
Message-ID: <596061.patch.241eaed2388b@nixpkgs.nixlore.dev>
In-Reply-To: <596061@nixpkgs.nixlore.dev>
References: <596061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596061/commits/241eaed2388b6a39209fd7ec98f1362b0d8148e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3732d40f5756a1b5024cafcaf2a6c30c4d136860)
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
