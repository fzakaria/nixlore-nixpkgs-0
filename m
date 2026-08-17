From: "Elijah Shaw-Rutschman" <elijahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autopxd2: fix pname
Date: Mon, 17 Aug 2026 21:06:28 +0000
Message-ID: <553712.patch.e7eaf947a86b@nixpkgs.nixlore.dev>
In-Reply-To: <553712@nixpkgs.nixlore.dev>
References: <553712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553712/commits/e7eaf947a86b1b0321c9b5ec326299e3b983c5d3
X-GitHub-Login: elijahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change pname from "python-autopxd2" to "autopxd2" to match the distribution name in pyproject.toml and resolve pythonMetadataCheckPhase failure.

Related to #545533
---
 pkgs/development/python-modules/autopxd2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autopxd2/default.nix b/pkgs/development/python-modules/autopxd2/default.nix
index ac98e106b73b..220fa2cbd00f 100644
--- a/pkgs/development/python-modules/autopxd2/default.nix
+++ b/pkgs/development/python-modules/autopxd2/default.nix
@@ -10,7 +10,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "python-autopxd2";
+  pname = "autopxd2";
   version = "3.2.3";
   pyproject = true;
   __structuredAttrs = true;
