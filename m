From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyembroidery: 1.5.1-unstable-2024-06-26 -> 1.0.1
Date: Sun, 24 Aug 2025 03:13:34 +0000
Message-ID: <436342.patch.4e4a0cf1d093@nixpkgs.nixlore.dev>
In-Reply-To: <436342@nixpkgs.nixlore.dev>
References: <436342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436342/commits/4e4a0cf1d093aba7b8a1537327c2e1596e1721d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyembroidery/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyembroidery/default.nix b/pkgs/development/python-modules/pyembroidery/default.nix
index a5830f5a388e..7a8588ea96d9 100644
--- a/pkgs/development/python-modules/pyembroidery/default.nix
+++ b/pkgs/development/python-modules/pyembroidery/default.nix
@@ -13,7 +13,7 @@ let
   # but the latest GitHub version stopped at 1.2.39. Further more Ink/Stitch requires the .exceptions
   # module which is absent from the PyPI release.
   # I guess this is *technically* the correct version name, but... yikes.
-  version = "1.5.1-unstable-2024-06-26";
+  version = "1.0.1";
 in
 buildPythonPackage {
   inherit pname version;
