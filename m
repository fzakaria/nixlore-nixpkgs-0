From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python3Packages.mypy-boto3-mediatailor: 1.44.2 -> 1.44.22
Date: Fri, 11 Dec 2026 07:49:40 +0000
Message-ID: <600660.patch.bccd9fcfcc84@nixpkgs.nixlore.dev>
In-Reply-To: <600660@nixpkgs.nixlore.dev>
References: <600660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600660/commits/bccd9fcfcc847806134394f0728b77ddaa42c324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4c22a37b9a8a..ce02ccf65d96 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -886,8 +886,8 @@ in
       "sha256-a4BR8AK7ZnI1EOtu2Jstq+53e7z+LvYb5oJRQfV2mqQ=";
 
   mypy-boto3-mediatailor =
-    buildMypyBoto3Package "mediatailor" "1.44.2"
-      "sha256-zjNA1ftNr49t6SSEzTWTH0A6ILIkQ8TpiVSsXEbbbZA=";
+    buildMypyBoto3Package "mediatailor" "1.44.22"
+      "sha256-Acwr3kiCiXcabe+hjjar2Dowo41tNhNZjseOLPanVKY=";
 
   mypy-boto3-medical-imaging =
     buildMypyBoto3Package "medical-imaging" "1.44.19"
