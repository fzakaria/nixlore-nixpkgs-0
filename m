From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python3Packages.mypy-boto3-ce: 1.43.22 -> 1.43.110
Date: Sat, 10 Oct 2026 07:44:39 +0000
Message-ID: <572376.patch.204ba18e98d5@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/204ba18e98d5a08259a1576744aa028b2d7f57e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4973246d63ad..fc61cb2d34d2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -179,8 +179,8 @@ in
       "sha256-vDaymYbrkY6fhBngtwo4S40vkqP+VYq1jlv6PUG7BFw=";
 
   mypy-boto3-ce =
-    buildMypyBoto3Package "ce" "1.43.22"
-      "sha256-1CgG2p0ddlGj4jttaV9ejP+DA7cRtAE56rJwMNPCgYw=";
+    buildMypyBoto3Package "ce" "1.43.110"
+      "sha256-rPSV6yw7Mzl8Kw+LsGKpInKSuw3pLIcs6gu70EP9PIs=";
 
   mypy-boto3-chime =
     buildMypyBoto3Package "chime" "1.43.0"
