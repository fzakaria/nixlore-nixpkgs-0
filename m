From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-markdown: 3.10.2.20261007 -> 3.11.2.20261029
Date: Wed, 04 Nov 2026 11:24:37 +0000
Message-ID: <583151.patch.3543897acd0e@nixpkgs.nixlore.dev>
In-Reply-To: <583151@nixpkgs.nixlore.dev>
References: <583151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583151/commits/3543897acd0ed4035670a71bffc1a9c44e55c042
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-markdown/default.nix b/pkgs/development/python-modules/types-markdown/default.nix
index 6f8230060fee..5b3fc89a0bc9 100644
--- a/pkgs/development/python-modules/types-markdown/default.nix
+++ b/pkgs/development/python-modules/types-markdown/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-markdown";
-  version = "3.10.2.20261007";
+  version = "3.11.2.20261029";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_markdown";
     inherit (finalAttrs) version;
-    hash = "sha256-AlnHBkMpH0oYQdeV36vNhjgGJdtoVOXepjn9qunkpiM=";
+    hash = "sha256-DlygU9ACqNkLGaHUgVpFANtoXMzmoQcgRv8PS/6ccnw=";
   };
 
   build-system = [ setuptools ];
