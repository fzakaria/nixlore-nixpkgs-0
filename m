From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cot: enable __structuredAttrs
Date: Thu, 27 Aug 2026 13:14:14 +0000
Message-ID: <557047.patch.55eb5404b95d@nixpkgs.nixlore.dev>
In-Reply-To: <557047@nixpkgs.nixlore.dev>
References: <557047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557047/commits/55eb5404b95db17c67e3b4b2bfd1b38613d45ed7
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index 7d3b3b9c6d88..b7cfc0312dea 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.2.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "cot";
     inherit (finalAttrs) version;
