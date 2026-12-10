From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mypy-boto3-connect-contact-lens: 1.44.5 -> 1.44.21
Date: Thu, 10 Dec 2026 07:41:29 +0000
Message-ID: <600207.patch.27469a613c12@nixpkgs.nixlore.dev>
In-Reply-To: <600207@nixpkgs.nixlore.dev>
References: <600207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600207/commits/27469a613c12793a8bb21a57327b075199b313a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9d84d8f3f071..72315f48f963 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -339,8 +339,8 @@ in
       "sha256-n0520kYnWaSloBpS7Ep6cryzR8WWZOeeQjefv/45a5E=";
 
   mypy-boto3-connect-contact-lens =
-    buildMypyBoto3Package "connect-contact-lens" "1.44.5"
-      "sha256-tZrUAur3/XHadXYq4CnWjSKmtm8DVrzoTIISr+MbrPk=";
+    buildMypyBoto3Package "connect-contact-lens" "1.44.21"
+      "sha256-3OmxIR91oYGokdt0i82VJJOr/yH7txCfEDyCTghwoxA=";
 
   mypy-boto3-connectcampaigns =
     buildMypyBoto3Package "connectcampaigns" "1.44.0"
