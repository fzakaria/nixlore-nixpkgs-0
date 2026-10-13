From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.mypy-boto3-pinpoint-sms-voice-v2: 1.43.108 -> 1.43.112
Date: Tue, 13 Oct 2026 06:41:13 +0000
Message-ID: <573508.patch.ecf632eb27fc@nixpkgs.nixlore.dev>
In-Reply-To: <573508@nixpkgs.nixlore.dev>
References: <573508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573508/commits/ecf632eb27fcdea97e2f2d19ffb09e2e1ef57643
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b4c4c5926e9d..b9373a7c3fe5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1038,8 +1038,8 @@ in
       "sha256-A8/WYxFn06rUXtcIHsKfs7HxvOBges0wDGskm31NIyw=";
 
   mypy-boto3-pinpoint-sms-voice-v2 =
-    buildMypyBoto3Package "pinpoint-sms-voice-v2" "1.43.108"
-      "sha256-5oAvQe+OTzfBAMyP3Mp/hFcF5rAuy2hXdhX+s43FtuU=";
+    buildMypyBoto3Package "pinpoint-sms-voice-v2" "1.43.112"
+      "sha256-gEedyGXQuVE/UPuVWB7AobxWl1OpDLHfXtVUO1JLfLA=";
 
   mypy-boto3-pipes =
     buildMypyBoto3Package "pipes" "1.43.0"
