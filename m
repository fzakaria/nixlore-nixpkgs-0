From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-organizations: 2.5.0 -> 2.6.0
Date: Mon, 09 Mar 2026 07:28:25 +0000
Message-ID: <498151.patch.a7518eedbe84@nixpkgs.nixlore.dev>
In-Reply-To: <498151@nixpkgs.nixlore.dev>
References: <498151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498151/commits/a7518eedbe8458cc450604f5daabe85bd3e0f3d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-organizations/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
index 54835ce3d366..e02591bd3f60 100644
--- a/pkgs/development/python-modules/django-organizations/default.nix
+++ b/pkgs/development/python-modules/django-organizations/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "django-organizations";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bennylope";
     repo = "django-organizations";
     tag = version;
-    hash = "sha256-lgri6CCITp1oYCwpH8vrUglphXOmwZ3KX5G/L29akrs=";
+    hash = "sha256-MgXB2gr7tWBXpgVfxLMI0RQWwAbhXlxdzyqk7XdEsWE=";
   };
 
   build-system = [ hatchling ];
