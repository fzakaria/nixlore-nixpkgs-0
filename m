From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peewee_3: 3.19.0 -> 4.5.3
Date: Sat, 17 Oct 2026 12:42:53 +0000
Message-ID: <575238.patch.a4162282ca27@nixpkgs.nixlore.dev>
In-Reply-To: <575238@nixpkgs.nixlore.dev>
References: <575238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575238/commits/a4162282ca27a4d34e69b8d9f737566e5800f9a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peewee/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peewee/3.nix b/pkgs/development/python-modules/peewee/3.nix
index 79fdc6eee4c3..82f22416c41c 100644
--- a/pkgs/development/python-modules/peewee/3.nix
+++ b/pkgs/development/python-modules/peewee/3.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "peewee";
-  version = "3.19.0";
+  version = "4.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coleifer";
     repo = "peewee";
     tag = version;
-    hash = "sha256-EO8gS5fMZ1GgJV2YMjy15XQGZa72fZF7dgG7RZUE9dA=";
+    hash = "sha256-hBZITssTdjXg8zqJfvhyI7aHoPKYxnJ0E8AHHrrncT4=";
   };
 
   build-system = [ setuptools ];
