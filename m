From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mypy-boto3-ce: 1.43.0 -> 1.43.22
Date: Thu, 04 Jun 2026 11:45:25 +0000
Message-ID: <527934.patch.375dcd80d3fa@nixpkgs.nixlore.dev>
In-Reply-To: <527934@nixpkgs.nixlore.dev>
References: <527934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527934/commits/375dcd80d3fa766dd2663ec8e40f63681fb09861
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 76018fe511bd..36a71503cfb6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -179,8 +179,8 @@ in
       "sha256-7xusmV+Ub1MkH3mGGYNQFlI1pfg9v69OzN2FUN3+DzY=";
 
   mypy-boto3-ce =
-    buildMypyBoto3Package "ce" "1.43.0"
-      "sha256-RsvQvkie+k0OMjgs30ZlwiRygo0LhZk0V7vMAXU6gQ8=";
+    buildMypyBoto3Package "ce" "1.43.22"
+      "sha256-1CgG2p0ddlGj4jttaV9ejP+DA7cRtAE56rJwMNPCgYw=";
 
   mypy-boto3-chime =
     buildMypyBoto3Package "chime" "1.43.0"
