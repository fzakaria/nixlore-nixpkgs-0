From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages/litellm: add expression dependency to proxy
Date: Fri, 21 Aug 2026 11:33:15 +0000
Message-ID: <555030.patch.6c8a3f4710cd@nixpkgs.nixlore.dev>
In-Reply-To: <555030@nixpkgs.nixlore.dev>
References: <555030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555030/commits/6c8a3f4710cd72941cb9634e509e286db7f32484
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 782e669fe596..56273871efb7 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -13,6 +13,7 @@
   buildPythonPackage,
   click,
   cryptography,
+  expression,
   fastapi,
   fastapi-sso,
   fastuuid,
@@ -120,6 +121,7 @@ buildPythonPackage rec {
       backoff
       boto3
       cryptography
+      expression
       fastapi
       fastapi-sso
       gunicorn
