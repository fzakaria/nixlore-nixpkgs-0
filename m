From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] python3Packages.docloud: fix homepage
Date: Fri, 25 Sep 2026 22:02:37 +0000
Message-ID: <566979.patch.57071dc35d46@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/57071dc35d46a3cbd117634d5adef0d842a44307
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docloud/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docloud/default.nix b/pkgs/development/python-modules/docloud/default.nix
index a15fc3ba7255..246b06fad485 100644
--- a/pkgs/development/python-modules/docloud/default.nix
+++ b/pkgs/development/python-modules/docloud/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "IBM Decision Optimization on Cloud Python client";
-    homepage = "https://onboarding-oaas.docloud.ibmcloud.com/software/analytics/docloud/";
+    homepage = "https://community.ibm.com/community/user/groups/community-home?communitykey=ab7de0fd-6f43-47a9-8261-33578a231bb7";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
