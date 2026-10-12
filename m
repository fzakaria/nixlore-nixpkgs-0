From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stanza: 1.14.0 -> 1.15.0
Date: Mon, 12 Oct 2026 04:21:03 +0000
Message-ID: <573066.patch.dddcb35b1c9a@nixpkgs.nixlore.dev>
In-Reply-To: <573066@nixpkgs.nixlore.dev>
References: <573066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573066/commits/dddcb35b1c9ae405a7e5e82d7b897e9f4ade1877
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stanfordnlp/stanza/releases/tag/v1.15.0
---
 pkgs/development/python-modules/stanza/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
index bc155e2f37d5..eee27b311013 100644
--- a/pkgs/development/python-modules/stanza/default.nix
+++ b/pkgs/development/python-modules/stanza/default.nix
@@ -9,6 +9,7 @@
   huggingface-hub,
   networkx,
   numpy,
+  orjson,
   peft,
   platformdirs,
   protobuf,
@@ -21,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stanza";
-  version = "1.14.0";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stanfordnlp";
     repo = "stanza";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+yt3FIOe51zzQVOm19LKYhlmoCANTQ299qLtP4JHF+Q=";
+    hash = "sha256-MmkAlXVfU7o6rXspQtnCQ2FAYgHAue7/JGSRh6CYl7Y=";
   };
 
   build-system = [ setuptools ];
@@ -38,6 +39,7 @@ buildPythonPackage (finalAttrs: {
     huggingface-hub
     networkx
     numpy
+    orjson
     peft
     platformdirs
     protobuf
