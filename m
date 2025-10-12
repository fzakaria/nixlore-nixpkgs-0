From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.traittypes: 0.2.1-unstable-2020-07-17 -> 0.2.3
Date: Sun, 12 Oct 2025 02:08:19 +0000
Message-ID: <451206.patch.194114a009cb@nixpkgs.nixlore.dev>
In-Reply-To: <451206@nixpkgs.nixlore.dev>
References: <451206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451206/commits/194114a009cb9955503c5c916bedc0e8c7d1517c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traittypes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
index bcd7ed2dfe20..3828ca79d0fe 100644
--- a/pkgs/development/python-modules/traittypes/default.nix
+++ b/pkgs/development/python-modules/traittypes/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "traittypes";
-  version = "0.2.1-unstable-2020-07-17";
+  version = "0.2.3";
   pyproject = true;
 
   disabled = isPy27;
