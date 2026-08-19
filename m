From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.liccheck: add pkg-resources-backport
Date: Wed, 19 Aug 2026 10:14:52 +0000
Message-ID: <554240.patch.577760c908ed@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/577760c908ed7d4eb43310dc64e701e6d8a624f4
X-GitHub-Login: MaxwellDupre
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
