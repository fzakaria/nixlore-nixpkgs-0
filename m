From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] python3Packages.urllib3: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:42:52 +0000
Message-ID: <546248.patch.d14501c9f907@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/d14501c9f90734fdcdfc52f0809503f984fb51cc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 3ff4ea706250..6cc779c2c3d3 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -93,6 +93,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "urllib3" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Powerful, user-friendly HTTP client for Python";
     homepage = "https://github.com/urllib3/urllib3";
