From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doorbirdpy: 3.0.12 -> 3.0.13
Date: Sun, 08 Nov 2026 06:58:49 +0000
Message-ID: <584845.patch.7406c52a3cf7@nixpkgs.nixlore.dev>
In-Reply-To: <584845@nixpkgs.nixlore.dev>
References: <584845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584845/commits/7406c52a3cf7422acbe0da80e92fe25eb3ab3bb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doorbirdpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/doorbirdpy/default.nix b/pkgs/development/python-modules/doorbirdpy/default.nix
index aea74f21ab96..84d786887c93 100644
--- a/pkgs/development/python-modules/doorbirdpy/default.nix
+++ b/pkgs/development/python-modules/doorbirdpy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "doorbirdpy";
-  version = "3.0.12";
+  version = "3.0.13";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "klikini";
     repo = "doorbirdpy";
     tag = version;
-    hash = "sha256-yJPORXU7hQ3TqSFZzyneQT4aAdrXqPmxnOwFQ665Vus=";
+    hash = "sha256-0YTI1t8n7zHXV8EQFCNt39MkD2mg2SkrcIXbRKoq/3k=";
   };
 
   build-system = [ setuptools ];
