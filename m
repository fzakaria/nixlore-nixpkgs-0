From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] python3Packages.mypy-boto3-mediapackagev2: 1.44.0 -> 1.44.1
Date: Thu, 12 Nov 2026 07:12:29 +0000
Message-ID: <587053.patch.6e68f8c664d5@nixpkgs.nixlore.dev>
In-Reply-To: <587053@nixpkgs.nixlore.dev>
References: <587053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587053/commits/6e68f8c664d535fa5f6ab7eb2a465ae1fb1e952d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 39308cca6b04..fbc454fded77 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -874,8 +874,8 @@ in
       "sha256-8pZKrIXovGCm5RWGN1mc5SSlzrKIXDjXayF/nhalNU0=";
 
   mypy-boto3-mediapackagev2 =
-    buildMypyBoto3Package "mediapackagev2" "1.44.0"
-      "sha256-pLD9V5pGynb6bwxbdpJ+jwSUOOxYUMBjuIOxwRvDXzo=";
+    buildMypyBoto3Package "mediapackagev2" "1.44.1"
+      "sha256-2tfCwiMV7o+TlUAZBgINKbb7KRIlAqNr9wBiuCPHpIs=";
 
   mypy-boto3-mediastore =
     buildMypyBoto3Package "mediastore" "1.44.0"
