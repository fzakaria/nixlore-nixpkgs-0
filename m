From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-hijack: 3.7.9 -> 3.8.1
Date: Fri, 16 Oct 2026 15:49:56 +0000
Message-ID: <574885.patch.af8fdf7644c1@nixpkgs.nixlore.dev>
In-Reply-To: <574885@nixpkgs.nixlore.dev>
References: <574885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574885/commits/af8fdf7644c1c0842d48a6538e93a5a6a58cc063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-hijack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-hijack/default.nix b/pkgs/development/python-modules/django-hijack/default.nix
index 3d5e132e8f14..801aa7b8e584 100644
--- a/pkgs/development/python-modules/django-hijack/default.nix
+++ b/pkgs/development/python-modules/django-hijack/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "django-hijack";
-  version = "3.7.9";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-hijack";
     repo = "django-hijack";
     tag = version;
-    hash = "sha256-TH0Zw2p75Q/zbPHbmWB3JgBGKwbE7dgq2xsLnm2BaR8=";
+    hash = "sha256-NaWbpZqrQir5gHp5eEYvJs5t9cW9BAWVUoLVv0PpMls=";
   };
 
   build-system = [
