From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smbus2: 0.6.0 -> 0.6.1
Date: Tue, 14 Apr 2026 02:25:19 +0000
Message-ID: <509795.patch.dcca91f8d480@nixpkgs.nixlore.dev>
In-Reply-To: <509795@nixpkgs.nixlore.dev>
References: <509795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509795/commits/dcca91f8d4805fb29d1871651f302857b3cbb3b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smbus2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smbus2/default.nix b/pkgs/development/python-modules/smbus2/default.nix
index 71e1dcadf18a..b8b5984ed8d0 100644
--- a/pkgs/development/python-modules/smbus2/default.nix
+++ b/pkgs/development/python-modules/smbus2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "smbus2";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kplindegaard";
     repo = "smbus2";
     tag = version;
-    hash = "sha256-GoXSDUmMnrJAfQ8EfCP5bdkq5g0nKLRHcvou5c6vZGU=";
+    hash = "sha256-CWcRlbZTLiB45DaV6rbhvlk8cTaEJgPAq/JDmbxD7H4=";
   };
 
   build-system = [ setuptools ];
