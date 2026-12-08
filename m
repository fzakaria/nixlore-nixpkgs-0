From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.mypy-boto3-chime-sdk-voice: 1.44.0 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:28 +0000
Message-ID: <599102.patch.28dac378709c@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/28dac378709c8381f95a904fe2bba537d1ef5c00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 77534db2bd12..e7040f4a993f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -203,8 +203,8 @@ in
       "sha256-r0bGqPNHTuDUOPXGRpOCmNTnWwK4C1o0nyZEtPnMPTM=";
 
   mypy-boto3-chime-sdk-voice =
-    buildMypyBoto3Package "chime-sdk-voice" "1.44.0"
-      "sha256-nvEcTYzI6seVmTfUEwftmeDR2Dd3EdFSc1/A2Wp9AjM=";
+    buildMypyBoto3Package "chime-sdk-voice" "1.44.20"
+      "sha256-r3m/s94P+Y3OpBY6bHXvJjgewa3oB1H8X3NfcDHjfGw=";
 
   mypy-boto3-cleanrooms =
     buildMypyBoto3Package "cleanrooms" "1.44.6"
