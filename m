From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celery-batches: 0.10 -> 0.11
Date: Sun, 18 Jan 2026 03:43:57 +0000
Message-ID: <481218.patch.987f2ee8cee1@nixpkgs.nixlore.dev>
In-Reply-To: <481218@nixpkgs.nixlore.dev>
References: <481218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481218/commits/987f2ee8cee11d709c029a6417a78d9e181fe8c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-batches/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
index e129dcf10248..25aaca78bfac 100644
--- a/pkgs/development/python-modules/celery-batches/default.nix
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "celery-batches";
-  version = "0.10";
+  version = "0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clokep";
     repo = "celery-batches";
     tag = "v${version}";
-    hash = "sha256-9RpM2aC3F88fJBoW8FDd6IN8KlZN+6ESrZFak9j0eNk=";
+    hash = "sha256-+1cpauali+MjDox0esw0+bveOEroIQ0DkuHQuwm/i4Q=";
   };
 
   build-system = [ setuptools ];
