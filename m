From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python312Packages.mypy-boto3-cleanrooms: 1.39.0 -> 1.39.16
Date: Thu, 31 Jul 2025 08:20:05 +0000
Message-ID: <429779.patch.92cfa6f92a40@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/92cfa6f92a4062af97c7e743d298607dfca5fc31
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3cb362b8caf4..548969255e88 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -210,8 +210,8 @@ rec {
       "sha256-l5h3p1f+KuO3l3KSNtESY6mly6rEzHCyziFNWsQvD5s=";
 
   mypy-boto3-cleanrooms =
-    buildMypyBoto3Package "cleanrooms" "1.39.0"
-      "sha256-yttoC0IpPiXGEogyZLGIU4NaJaUPkqi+OFNrR6KKBrg=";
+    buildMypyBoto3Package "cleanrooms" "1.39.16"
+      "sha256-8nUKUeKeHPPNdTIlvp7ubg1/VR0NG3i/Y6xm7WrH+zE=";
 
   mypy-boto3-cloud9 =
     buildMypyBoto3Package "cloud9" "1.39.0"
