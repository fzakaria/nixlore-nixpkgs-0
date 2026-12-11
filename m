From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.mypy-boto3-connect: 1.44.20 -> 1.44.22
Date: Fri, 11 Dec 2026 07:49:32 +0000
Message-ID: <600660.patch.db7c5344fb0e@nixpkgs.nixlore.dev>
In-Reply-To: <600660@nixpkgs.nixlore.dev>
References: <600660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600660/commits/db7c5344fb0eb9251d76750273597d859fb55909
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a307c53ce076..0c4dc09896b9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-/2LcLw4BMuZiq3tkMOhBYreupKRyPKW9p2clPd9cPL8=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.44.20"
-      "sha256-n0520kYnWaSloBpS7Ep6cryzR8WWZOeeQjefv/45a5E=";
+    buildMypyBoto3Package "connect" "1.44.22"
+      "sha256-n3VYa/is+FaAnoM64+q186jU3IaMo4zWwT/qRfZjOvQ=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.44.21"
