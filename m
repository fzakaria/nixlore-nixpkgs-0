From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.34.0 -> 2.35.0
Date: Wed, 29 Jul 2026 15:17:03 +0000
Message-ID: <547119.patch.40e4fb03699e@nixpkgs.nixlore.dev>
In-Reply-To: <547119@nixpkgs.nixlore.dev>
References: <547119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547119/commits/40e4fb03699ed7509c9d64742a4f36dfdb8aacdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index 174b1de16d7b..2a3189ee867f 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.34.0";
+  version = "2.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z+KBM+Harhqlcx9Sf6XKyPmfQO7Atel1BjShVjdPyiI=";
+    hash = "sha256-jzt1f/i7oZlt7JXRGj5j2DSW4KCcvUYlWiNu9oMruPs=";
   };
 
   build-system = [ setuptools ];
