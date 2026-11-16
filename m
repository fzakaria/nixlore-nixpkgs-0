From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-markdown: 3.11.2.20261029 -> 3.11.3.20261108
Date: Mon, 16 Nov 2026 13:51:36 +0000
Message-ID: <589026.patch.3078133958d1@nixpkgs.nixlore.dev>
In-Reply-To: <589026@nixpkgs.nixlore.dev>
References: <589026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589026/commits/3078133958d125dfb44811352ebf009f01a11822
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-markdown/default.nix b/pkgs/development/python-modules/types-markdown/default.nix
index 5b3fc89a0bc9..e7a6b8307cc1 100644
--- a/pkgs/development/python-modules/types-markdown/default.nix
+++ b/pkgs/development/python-modules/types-markdown/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-markdown";
-  version = "3.11.2.20261029";
+  version = "3.11.3.20261108";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_markdown";
     inherit (finalAttrs) version;
-    hash = "sha256-DlygU9ACqNkLGaHUgVpFANtoXMzmoQcgRv8PS/6ccnw=";
+    hash = "sha256-6sAYj8jay/m7vqaKCu6Yx9OwAI+LHe8aFBzWad18cIo=";
   };
 
   build-system = [ setuptools ];
