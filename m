From: "TheToddLuci0" <26094248+TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.djangorestframework_3_17: 3.17.1 -> 3.17.2 Fixes CVE-2026-73229 and CVE-2026-73228 https://github.com/encode/django-rest-framework/compare/3.17.1...3.17.2
Date: Sat, 28 Nov 2026 16:00:32 +0000
Message-ID: <594616.patch.48e93841ad7f@nixpkgs.nixlore.dev>
In-Reply-To: <594616@nixpkgs.nixlore.dev>
References: <594616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594616/commits/48e93841ad7f6834d2acabe8247181bdbe5be7d9
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djangorestframework/3_17.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/3_17.nix b/pkgs/development/python-modules/djangorestframework/3_17.nix
index 25e71dd8d42a..b13cf798cd5c 100644
--- a/pkgs/development/python-modules/djangorestframework/3_17.nix
+++ b/pkgs/development/python-modules/djangorestframework/3_17.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "djangorestframework";
-  version = "3.17.1";
+  version = "3.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "encode";
     repo = "django-rest-framework";
     tag = finalAttrs.version;
-    hash = "sha256-hDAtICtVFeEXRgR5Shb0IdVlLkpf/TBDWw+2cOLJTfw=";
+    hash = "sha256-K2c8o3DEHyhg85RVmvMM7SmmDHp1/SFz42jlcBnKmU4=";
   };
 
   build-system = [ setuptools ];
