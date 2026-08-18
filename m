From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.liccheck: add pkg-resources-backport
Date: Tue, 18 Aug 2026 15:18:12 +0000
Message-ID: <553966.patch.86be9a2cffed@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/86be9a2cffed6e7fe0b6a3778ac6745ef26af424
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liccheck/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/liccheck/default.nix b/pkgs/development/python-modules/liccheck/default.nix
index ba18d02a1c5c..fdf025b3038f 100644
--- a/pkgs/development/python-modules/liccheck/default.nix
+++ b/pkgs/development/python-modules/liccheck/default.nix
@@ -4,6 +4,7 @@
   configparser,
   fetchFromGitHub,
   pip,
+  pkg-resources-backport,
   pytest-mock,
   pytestCheckHook,
   python3-openid,
@@ -28,6 +29,7 @@ buildPythonPackage rec {
 
   dependencies = [
     configparser
+    pkg-resources-backport
     semantic-version
     toml
   ];
