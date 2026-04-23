From: "f" <socials.fl@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vncdotool: modernize build attributes
Date: Thu, 23 Apr 2026 19:05:51 +0000
Message-ID: <512872.patch.e19092f5b8c6@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872/commits/e19092f5b8c6ba3fdc5062e3dfc3bdceb66f54c1
X-GitHub-Login: crbyxwpzfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vncdotool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vncdotool/default.nix b/pkgs/development/python-modules/vncdotool/default.nix
index 3bd7a0c85e5b..e09e95ab2698 100644
--- a/pkgs/development/python-modules/vncdotool/default.nix
+++ b/pkgs/development/python-modules/vncdotool/default.nix
@@ -24,9 +24,9 @@ buildPythonPackage rec {
     hash = "sha256-CXxuaAi/B7NiGp1dhhe7iBw0qOdPfsKg7zMMwavGCW8=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pillow
     cryptography
     twisted
