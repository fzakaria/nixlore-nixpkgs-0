From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.columnize: disable auto-updates
Date: Sat, 13 Dec 2025 18:14:36 +0000
Message-ID: <470511.patch.cd4c6608d533@nixpkgs.nixlore.dev>
In-Reply-To: <470511@nixpkgs.nixlore.dev>
References: <470511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470511/commits/cd4c6608d533ea7db049f2928bfa59a7c7fb235b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/columnize/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/columnize/default.nix b/pkgs/development/python-modules/columnize/default.nix
index e33ac648ad68..60ea54eceb94 100644
--- a/pkgs/development/python-modules/columnize/default.nix
+++ b/pkgs/development/python-modules/columnize/default.nix
@@ -11,6 +11,9 @@ buildPythonPackage rec {
   version = "0.3.11";
   pyproject = true;
 
+  # 3.11 is the git tag for the 0.3.11 version
+  # r-ryantm keeps trying to change the version to 3.11
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "rocky";
     repo = "pycolumnize";
