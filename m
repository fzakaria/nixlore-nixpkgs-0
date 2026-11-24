From: "Lyndon Sanche" <lsanche@lyndeno.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lubelogger: 1.7.4 -> 1.7.5
Date: Tue, 24 Nov 2026 23:17:12 +0000
Message-ID: <592734.patch.ddf243327421@nixpkgs.nixlore.dev>
In-Reply-To: <592734@nixpkgs.nixlore.dev>
References: <592734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592734/commits/ddf2433274213911dcef884241b661f5278fdf53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ac7def27d6fadb3f9203ea6cc3315fbbb46f4d5)
---
 pkgs/by-name/lu/lubelogger/deps.json   | 20 +++++---------------
 pkgs/by-name/lu/lubelogger/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/lu/lubelogger/deps.json b/pkgs/by-name/lu/lubelogger/deps.json
index 29406f987604..e5a59e14764c 100644
--- a/pkgs/by-name/lu/lubelogger/deps.json
+++ b/pkgs/by-name/lu/lubelogger/deps.json
@@ -1,9 +1,4 @@
 [
-  {
-    "pname": "BouncyCastle.Cryptography",
-    "version": "2.7.0",
-    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
-  },
   {
     "pname": "CsvHelper",
     "version": "33.1.0",
@@ -16,8 +11,8 @@
   },
   {
     "pname": "MailKit",
-    "version": "4.18.1",
-    "hash": "sha256-w3ncBmlPkTTfKH87ZPhKg4ZaLseFmwfcttqsO6NuBjo="
+    "version": "5.0.0",
+    "hash": "sha256-GAfjWvOj6+JeKKJsZzA/uNOB2PyeLF6cPu9n20Xxz5k="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -45,18 +40,13 @@
     "hash": "sha256-Tkkc4HFS/Fw6Z6jqUKuI8TSLGYutTs+r1mAvXuJQ6fc="
   },
   {
-    "pname": "MimeKit",
-    "version": "4.18.1",
-    "hash": "sha256-W15tP12RW7aPyzlHD0eJ+5TDwggQkjZ3Hih+qDyyQYs="
+    "pname": "MimeKit.Core",
+    "version": "5.0.0",
+    "hash": "sha256-zbbLjQez8I/CKRM+/zFZ1ISJqTIPryjQGrBcdSlM/Cg="
   },
   {
     "pname": "Npgsql",
     "version": "9.0.5",
     "hash": "sha256-5AF0qiVQwfKUqCXSFb+oJhe3Q1wwK9F9+Q9/A4RTIdo="
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.0",
-    "hash": "sha256-d3sLG+LZ3+N/h/6gdJcVKOgbBO6wYb66NfXalAEDqnE="
   }
 ]
diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 97ec5f5f3d81..460670457a59 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "lubelogger";
-  version = "1.7.4";
+  version = "1.7.5";
 
   src = fetchFromGitHub {
     owner = "hargata";
     repo = "lubelog";
     rev = "v${version}";
-    hash = "sha256-Rk5Ivrl3M2qUbNaNGJhZpDH4CS6pIpIpqwFlD6g8Nzw=";
+    hash = "sha256-oCaPyx4obn6M3+tbuaz4nwsguFRRK3cvZt1KbHpjFA4=";
   };
 
   projectFile = "CarCareTracker.sln";
