From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multi-key-dict: 2.0.3 -> 2.0.4
Date: Thu, 05 Nov 2026 11:20:25 +0000
Message-ID: <583578.patch.2ac97780125c@nixpkgs.nixlore.dev>
In-Reply-To: <583578@nixpkgs.nixlore.dev>
References: <583578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583578/commits/2ac97780125c3bda282f3d52bd74ef7b3457c8d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multi-key-dict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multi-key-dict/default.nix b/pkgs/development/python-modules/multi-key-dict/default.nix
index a4ead4ea1122..a000c1b31acd 100644
--- a/pkgs/development/python-modules/multi-key-dict/default.nix
+++ b/pkgs/development/python-modules/multi-key-dict/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "multi-key-dict";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "multi_key_dict";
     inherit version;
-    hash = "sha256-3uvewXqjChxDLLP0N+gfhiHhwFQqDAYXp09x4jLpk54=";
+    hash = "sha256-NLD+zkRcrgFH8NzVQikOyMq4OoAFNYkKa3xhXAx3nQg=";
   };
 
   nativeBuildInputs = [ setuptools ];
