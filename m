From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] python312Packages.mypy-boto3-mediaconvert: 1.39.0 -> 1.39.8
Date: Fri, 18 Jul 2025 18:56:29 +0000
Message-ID: <426460.patch.6f79dcd7e1c2@nixpkgs.nixlore.dev>
In-Reply-To: <426460@nixpkgs.nixlore.dev>
References: <426460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426460/commits/6f79dcd7e1c24bd137081490847bb80f95b21fd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7c3c5e043d33..268768bd33ab 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -695,7 +695,7 @@ in rec {
     "sha256-lV6OYMq38rygAB43zS+JqEmB9Jf1im/kBGTC01NquT0=";
 
   mypy-boto3-mediaconvert = buildMypyBoto3Package "mediaconvert" "1.39.0"
-    "sha256-uAn1bdgNVWL7cgdX6zRnLt1FncnrndcmyLGXOQchAUU=";
+    "sha256-/aE/QVt1ylUlDkkrqSZ9ofK9YV+glWp0QZQnE+K+ADc=";
 
   mypy-boto3-medialive = buildMypyBoto3Package "medialive" "1.39.0"
     "sha256-5J3pjXFJH6oED2Sf77mJF6GbnIKo7dRlaUqu0Hz8+P0=";
