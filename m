From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peewee-migrate_1: 1.15.0 -> 2.3.0
Date: Sat, 17 Oct 2026 12:42:00 +0000
Message-ID: <575235.patch.cf3c692e0440@nixpkgs.nixlore.dev>
In-Reply-To: <575235@nixpkgs.nixlore.dev>
References: <575235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575235/commits/cf3c692e04408b7d8e0f6d051b918700bea2368d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peewee-migrate/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peewee-migrate/1.nix b/pkgs/development/python-modules/peewee-migrate/1.nix
index 5fac20c136bc..35540012c68c 100644
--- a/pkgs/development/python-modules/peewee-migrate/1.nix
+++ b/pkgs/development/python-modules/peewee-migrate/1.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "peewee-migrate";
-  version = "1.15.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klen";
     repo = "peewee_migrate";
     tag = version;
-    hash = "sha256-AFZW4vVHAuvdjA3t37YcOqVmwhZ1sU25L+YVP7BvMhQ=";
+    hash = "sha256-YWkEXTqzPVJbNK4117spYl8hOhu4kl7QhlXDONtlgSA=";
   };
 
   postPatch = ''
