From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] python3Packages.mypy-boto3-ec2: 1.44.0 -> 1.44.1
Date: Thu, 12 Nov 2026 07:12:25 +0000
Message-ID: <587053.patch.aa115b4ec0d9@nixpkgs.nixlore.dev>
In-Reply-To: <587053@nixpkgs.nixlore.dev>
References: <587053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587053/commits/aa115b4ec0d96be957d02858f8fc07ef12937495
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 19ea8dc9898d..a162b3a5a58c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-8bU5bePN3fhzl37c+bCBBST10W5YVatCle+ckcXV74I=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.44.0"
-      "sha256-R9TOCFcoJRDJKScT3MtdjJMWcSVCS2ZH58+mtF3w/V4=";
+    buildMypyBoto3Package "ec2" "1.44.1"
+      "sha256-qUdAGgJ06355DQqoerU0ScSfzM9+TBOn4+1Zu1eGS1M=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.44.0"
