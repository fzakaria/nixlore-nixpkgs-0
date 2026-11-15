From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copr-cli: 2.6 -> 2.9
Date: Sun, 15 Nov 2026 10:03:19 +0000
Message-ID: <588531.patch.bb09c4d38440@nixpkgs.nixlore.dev>
In-Reply-To: <588531@nixpkgs.nixlore.dev>
References: <588531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588531/commits/bb09c4d3844045363df9fe87c973a52926afe169
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copr-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copr-cli/package.nix b/pkgs/by-name/co/copr-cli/package.nix
index 6f4b02090842..b9a690178e34 100644
--- a/pkgs/by-name/co/copr-cli/package.nix
+++ b/pkgs/by-name/co/copr-cli/package.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "copr-cli";
-  version = "2.6";
+  version = "2.9";
   pyproject = true;
 
   src = fetchPypi {
     pname = "copr_cli";
     inherit (finalAttrs) version;
-    hash = "sha256-smNR1kg8IcN0p2iVFZlNMpHy1GqhEQJEAv04qdvhBLM=";
+    hash = "sha256-U/0aX5CaAJchQhBEP2DZjXPVzfkUgB22vWCT7fXr598=";
   };
 
   build-system = with python3Packages; [ setuptools ];
