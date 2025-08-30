From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynng: 0.8.1-unstable-2025-05-14 -> 0.9.0
Date: Sat, 30 Aug 2025 16:02:45 +0000
Message-ID: <438657.patch.fc136283a3e8@nixpkgs.nixlore.dev>
In-Reply-To: <438657@nixpkgs.nixlore.dev>
References: <438657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438657/commits/fc136283a3e84ee4a4552652d1002c8ee13c05db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
index 40834e556e0f..f003b3e3187f 100644
--- a/pkgs/development/python-modules/pynng/default.nix
+++ b/pkgs/development/python-modules/pynng/default.nix
@@ -31,7 +31,7 @@ let
 in
 buildPythonPackage {
   pname = "pynng";
-  version = "0.8.1-unstable-2025-05-14";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
