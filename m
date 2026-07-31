From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 13.5.1 -> 13.7.0
Date: Fri, 31 Jul 2026 14:19:38 +0000
Message-ID: <547774.patch.380be3fd869a@nixpkgs.nixlore.dev>
In-Reply-To: <547774@nixpkgs.nixlore.dev>
References: <547774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547774/commits/380be3fd869ac37e437ed7525568314c6e815b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 33 ++++++++++++++++++++++++----
 pkgs/by-name/li/libation/package.nix |  4 ++--
 2 files changed, 31 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index 483200e167e9..85a86d6df61e 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -11,8 +11,8 @@
   },
   {
     "pname": "AudibleApi",
-    "version": "10.2.0.1",
-    "hash": "sha256-z0IzuOE8eDWyyz7gf1gMGdVMMIhs6axoAceaafaZbbw="
+    "version": "10.3.1.1",
+    "hash": "sha256-XwbQnif59IrSKbSA3/RCd0QVdJ06R7fDs1Wz1bSxkzo="
   },
   {
     "pname": "Avalonia",
@@ -149,15 +149,25 @@
     "version": "33.1.0",
     "hash": "sha256-pEfX4o63xupI7uuwe6qa05One0pJ7UbzzJqLh4Shju8="
   },
+  {
+    "pname": "Devlooped.CredentialManager",
+    "version": "2.7.0",
+    "hash": "sha256-sXhXYOzB0Ma0wvtrAKOlnUZ4lYfaMnyH6Ngd5DYwOQA="
+  },
   {
     "pname": "Dinah.Core",
     "version": "10.0.0.1",
     "hash": "sha256-xKcoEa/JeuDNoIOBks8g3PMIpHvio9ptN7iLlIbCnhU="
   },
+  {
+    "pname": "Dinah.Core",
+    "version": "10.2.0.1",
+    "hash": "sha256-VN1cFD8qEhXqUm88XwlII9B1zUib0cCgK7umCdU31I0="
+  },
   {
     "pname": "Dinah.EntityFrameworkCore",
-    "version": "10.0.0.1",
-    "hash": "sha256-Y0dbs7GiaPZ+YcVFuiXUuHeIR664+Bctus4Zq7iTQkE="
+    "version": "10.2.0.1",
+    "hash": "sha256-uR6er2o9k1B5rxhbQ7JkO335jYYMWZ8/YUShFnveIf0="
   },
   {
     "pname": "DocumentFormat.OpenXml",
@@ -169,6 +179,11 @@
     "version": "3.1.1",
     "hash": "sha256-nmmxTIrtTmROSWkufbfqljGVyl0junW9d1bcAKDr8Mo="
   },
+  {
+    "pname": "DotNetConfig",
+    "version": "1.2.0",
+    "hash": "sha256-gbhocVVZQ61VKJMUhdL7O62qTzYNUhh/LopLH67GsLw="
+  },
   {
     "pname": "DynamicData",
     "version": "9.4.31",
@@ -804,6 +819,16 @@
     "version": "10.0.0",
     "hash": "sha256-hoR1lVXVEUXfItNzJ23/SRybLBqaf4ZYzJBjlWgHpSM="
   },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "10.0.10",
+    "hash": "sha256-sKm55fvpXHZIH5Jw+zTz06BwMb8Nog5+1LgxPyU5lbk="
+  },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "8.0.0",
+    "hash": "sha256-fb0pa9sQxN+mr0vnXg1Igbx49CaOqS+GDkTfWNboUvs="
+  },
   {
     "pname": "System.ServiceProcess.ServiceController",
     "version": "10.0.0",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 35ed8732b8a7..88a97b2fa456 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -16,13 +16,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "13.5.1";
+  version = "13.7.0";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-DDLvblSJHKhOMGYwi89cy14sgm3TyM4f0B9SVs57HGg=";
+    hash = "sha256-IFJbb/qtbxOG0lucjsuHGSuztG8KY+G3+HgScruO1g8=";
   };
 
   sourceRoot = "${src.name}/Source";
