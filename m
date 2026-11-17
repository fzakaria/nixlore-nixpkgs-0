From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-admin-sortable2: 2.3.1 -> 2.4
Date: Tue, 17 Nov 2026 09:10:19 +0000
Message-ID: <589413.patch.992fd9b2cc26@nixpkgs.nixlore.dev>
In-Reply-To: <589413@nixpkgs.nixlore.dev>
References: <589413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589413/commits/992fd9b2cc264fc129d041f5997187a671d16e00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-admin-sortable2/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
index 0f807c961ce5..e86128ff7830 100644
--- a/pkgs/development/python-modules/django-admin-sortable2/default.nix
+++ b/pkgs/development/python-modules/django-admin-sortable2/default.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "django-admin-sortable2";
-  version = "2.3.1";
+  version = "2.4";
 
   src = fetchFromGitHub {
     owner = "jrief";
     repo = "django-admin-sortable2";
     tag = version;
-    hash = "sha256-noY0SELM+ZBWDoZ/pl1oUV/S0VICtG7sSaCtPGjjOpQ=";
+    hash = "sha256-mTnJAhuikp14XP6XxvY7Cmn/OUuKnq1xGX5xFrlKGPw=";
   };
 
   assets = buildNpmPackage {
