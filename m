From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celery-batches: 0.12 -> 0.12.1
Date: Mon, 30 Nov 2026 07:02:55 +0000
Message-ID: <595422.patch.2292e5509dba@nixpkgs.nixlore.dev>
In-Reply-To: <595422@nixpkgs.nixlore.dev>
References: <595422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595422/commits/2292e5509dba2e716798709cdd3044223908084b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-batches/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
index da6ae144f110..b97ee639c1fa 100644
--- a/pkgs/development/python-modules/celery-batches/default.nix
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "celery-batches";
-  version = "0.12";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clokep";
     repo = "celery-batches";
     tag = "v${version}";
-    hash = "sha256-rnxh1RnZ9hr1z9DBqU2mSzGbmEv8dk7Ol3Ub/KzhyqU=";
+    hash = "sha256-6MjUhDTMPV2JjffoywS6skmKuoDKlOjTeSwT2niTtu8=";
   };
 
   build-system = [ setuptools ];
