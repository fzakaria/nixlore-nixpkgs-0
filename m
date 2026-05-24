From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] darwin.mail_cmds: 41 -> 43
Date: Sun, 24 May 2026 18:36:22 +0000
Message-ID: <523715.patch.7111ad6ed7bd@nixpkgs.nixlore.dev>
In-Reply-To: <523715@nixpkgs.nixlore.dev>
References: <523715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523715/commits/7111ad6ed7bd4523edd5a1a3a35fbc03e304c83d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/mail_cmds/compare/mail_cmds-41...mail_cmds-43
(cherry picked from commit a90fc6279376633863e9f9bd52d1a9719630a9fe)
---
 pkgs/os-specific/darwin/by-name/ma/mail_cmds/package.nix | 2 +-
 pkgs/os-specific/darwin/sourceRelease/versions.json      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ma/mail_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ma/mail_cmds/package.nix
index b29e711251d6..01eb728f2eb6 100644
--- a/pkgs/os-specific/darwin/by-name/ma/mail_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ma/mail_cmds/package.nix
@@ -14,7 +14,7 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-6rBflDgQkqWDc8XPLgKIO703bMamg2QlhUnP71hBX3I=";
+  xcodeHash = "sha256-X9WKaCXm7gJI04iOJ3upmqTwZ6Lw+JjH0xSs+ng/9J0=";
 
   meta.description = "Traditional mail command for Darwin";
 }
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index e77862dd91a3..6e4f2b81be0d 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -228,8 +228,8 @@
     "version": "2881.100.56.0.1"
   },
   "mail_cmds": {
-    "hash": "sha256-peoaHopJaYDqyE4TGfLx7W1K2KsFZmHLWr8Er/HpA90=",
-    "version": "41"
+    "hash": "sha256-xAU0HNDC2jmzYqnWWIzUjV0Kldl3SHMvM66Pl6kK8/0=",
+    "version": "43"
   },
   "misc_cmds": {
     "hash": "sha256-04uBS16nNrg73Fqh4Obev7nQDjTTlY4f5+pEv3i0FIU=",
