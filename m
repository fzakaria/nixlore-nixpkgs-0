From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.viv-utils: remove disabled
Date: Wed, 08 Oct 2025 16:58:20 +0000
Message-ID: <449996.patch.d40fc0085ede@nixpkgs.nixlore.dev>
In-Reply-To: <449996@nixpkgs.nixlore.dev>
References: <449996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449996/commits/d40fc0085edec376bb36010e0126eb8d35b38644
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viv-utils/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/viv-utils/default.nix b/pkgs/development/python-modules/viv-utils/default.nix
index 9d93a510c814..45d0aa601e12 100644
--- a/pkgs/development/python-modules/viv-utils/default.nix
+++ b/pkgs/development/python-modules/viv-utils/default.nix
@@ -8,7 +8,6 @@
   pytest-sugar,
   pytestCheckHook,
   python-flirt,
-  pythonOlder,
   setuptools-scm,
   typing-extensions,
   vivisect,
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "0.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "williballenthin";
     repo = "viv-utils";
