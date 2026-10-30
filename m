From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] python3Packages.oslo-concurrency: 7.4.1 -> 7.6.1
Date: Fri, 30 Oct 2026 11:21:22 +0000
Message-ID: <580938.patch.8b3bfaad218a@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/8b3bfaad218a939a76b12218c2930ee836c967b0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/oslo.concurrency/compare/7.4.1...7.6.1
---
 pkgs/development/python-modules/oslo-concurrency/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index 204fc7c1c33a..2a356915763d 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oslo-concurrency";
-  version = "7.4.1";
+  version = "7.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.concurrency";
     tag = finalAttrs.version;
-    hash = "sha256-NZ6OsaDwqEsW2FZEi8cjXkLa7EwVqt3mYPRkG/jGiFM=";
+    hash = "sha256-X+ih9HvDvNUjMDP8l6cPoBigESWFBz9mBhg9M0tubn8=";
   };
 
   postPatch = ''
