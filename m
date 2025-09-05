From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyworxcloud: 4.1.43 -> 4.1.46
Date: Fri, 05 Sep 2025 00:31:47 +0000
Message-ID: <440280.patch.cd363793dd7f@nixpkgs.nixlore.dev>
In-Reply-To: <440280@nixpkgs.nixlore.dev>
References: <440280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440280/commits/cd363793dd7fd7dc1b1a8f62152284d18831d67d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyworxcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index e57008504932..d0f511b91bae 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyworxcloud";
-  version = "4.1.43";
+  version = "4.1.46";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pyworxcloud";
     tag = "v${version}";
-    hash = "sha256-DMkyek9Y3vQnzcds5MUALVH3o1dW6X6eIkurFC8rLO4=";
+    hash = "sha256-JRmAARfmGRWdUj4J2CqUaRd+S9itZgCxqbRl78Iub+o=";
   };
 
   build-system = [ poetry-core ];
