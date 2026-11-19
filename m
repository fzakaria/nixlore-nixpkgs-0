From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celery-batches: 0.11 -> 0.12
Date: Thu, 19 Nov 2026 02:13:58 +0000
Message-ID: <590198.patch.3db66e5d2b2b@nixpkgs.nixlore.dev>
In-Reply-To: <590198@nixpkgs.nixlore.dev>
References: <590198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590198/commits/3db66e5d2b2b0422eb3c4442b68fd1089205e9f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-batches/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
index efce7aa44824..da6ae144f110 100644
--- a/pkgs/development/python-modules/celery-batches/default.nix
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "celery-batches";
-  version = "0.11";
+  version = "0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clokep";
     repo = "celery-batches";
     tag = "v${version}";
-    hash = "sha256-+1cpauali+MjDox0esw0+bveOEroIQ0DkuHQuwm/i4Q=";
+    hash = "sha256-rnxh1RnZ9hr1z9DBqU2mSzGbmEv8dk7Ol3Ub/KzhyqU=";
   };
 
   build-system = [ setuptools ];
