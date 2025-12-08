From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] biliass: disable auto update
Date: Mon, 08 Dec 2025 16:15:04 +0000
Message-ID: <469028.patch.d66663fa66e7@nixpkgs.nixlore.dev>
In-Reply-To: <469028@nixpkgs.nixlore.dev>
References: <469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469028/commits/d66663fa66e77b5b34a3ed97ffd8191eb4ae297e
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biliass/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
index a3a34d2ca910..b1db00398b2b 100644
--- a/pkgs/development/python-modules/biliass/default.nix
+++ b/pkgs/development/python-modules/biliass/default.nix
@@ -8,6 +8,8 @@
   libiconv,
 }:
 
+# r-ryantm wants to downgrade
+# nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "biliass";
   version = "2.3.1";
