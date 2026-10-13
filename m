From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-synologydsm-api: 2.10.4 -> 2.11.1
Date: Tue, 13 Oct 2026 21:55:21 +0000
Message-ID: <573789.patch.612dd6cda627@nixpkgs.nixlore.dev>
In-Reply-To: <573789@nixpkgs.nixlore.dev>
References: <573789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573789/commits/612dd6cda627a1dd740b6fcac8ba857dd55542eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/py-synologydsm-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-synologydsm-api/default.nix b/pkgs/development/python-modules/py-synologydsm-api/default.nix
index 44d0a7315eb5..3c5d3aa694e1 100644
--- a/pkgs/development/python-modules/py-synologydsm-api/default.nix
+++ b/pkgs/development/python-modules/py-synologydsm-api/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "py-synologydsm-api";
-  version = "2.10.4";
+  version = "2.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "py-synologydsm-api";
     tag = "v${version}";
-    hash = "sha256-r2f/fVcDg9zDjTBKupkNQD4zQbeTKvZB7AWyncrRKH8=";
+    hash = "sha256-6rLfH5s2QrRsIDvqWuikzXGeEGkzykkvx72OU0MAe8k=";
   };
 
   build-system = [ setuptools ];
