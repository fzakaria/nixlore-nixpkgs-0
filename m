From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] python3Packages.mypy-boto3-athena: 1.44.17 -> 1.44.23
Date: Fri, 11 Dec 2026 07:49:30 +0000
Message-ID: <600660.patch.1b999d8a2914@nixpkgs.nixlore.dev>
In-Reply-To: <600660@nixpkgs.nixlore.dev>
References: <600660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600660/commits/1b999d8a29143f144e43be4e7ccc70b8454a81e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5a681004aa31..af07cbba3863 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -139,8 +139,8 @@ in
       "sha256-FyldpLYeUMJe3YMXdhgffb8he0jkE2RQqNDZEbqSM5A=";
 
   mypy-boto3-athena =
-    buildMypyBoto3Package "athena" "1.44.17"
-      "sha256-DZjuYDCmDkszNhsrvWApCTiUcOH0YzqNorV4ZG2NVos=";
+    buildMypyBoto3Package "athena" "1.44.23"
+      "sha256-ORHOHu/3NsJKketF1TmfqGlvoDeUnAD08aBp/RHnHFY=";
 
   mypy-boto3-auditmanager =
     buildMypyBoto3Package "auditmanager" "1.44.0"
