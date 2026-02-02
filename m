From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: 2.20.0 -> 2.20.2
Date: Mon, 02 Feb 2026 17:45:25 +0000
Message-ID: <486343.patch.bf9ebe97c02e@nixpkgs.nixlore.dev>
In-Reply-To: <486343@nixpkgs.nixlore.dev>
References: <486343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486343/commits/bf9ebe97c02e0258489cccb9151047aa0e9a7e15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 8d47672ed5f9..60d7891f28cd 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.20.0";
+  version = "2.20.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     owner = "ansible";
     repo = "ansible";
     tag = "v${version}";
-    hash = "sha256-4kTBzDHDfdHR/W4edxrGtWhg6TRLMtdEgUZYcn8cFQg=";
+    hash = "sha256-pjdKJu5n4Xd5MKa99OmvSeuqz/HheEWncSMuV1l9LWI=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
