From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signalrcore: 1.0.2 -> 1.0.4
Date: Wed, 11 Nov 2026 10:55:21 +0000
Message-ID: <586674.patch.3e78da811c08@nixpkgs.nixlore.dev>
In-Reply-To: <586674@nixpkgs.nixlore.dev>
References: <586674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586674/commits/3e78da811c08c2a6f0bfaa941610fb304787a0dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signalrcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
index 9cfe19726513..7363cde82b89 100644
--- a/pkgs/development/python-modules/signalrcore/default.nix
+++ b/pkgs/development/python-modules/signalrcore/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "signalrcore";
-  version = "1.0.2";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mandrewcito";
     repo = "signalrcore";
     tag = version;
-    hash = "sha256-BLbD6IYo4YN1bvB33MIfHUVPEIm1DND5oh/k07e4odI=";
+    hash = "sha256-KY8neeCtjHz/7ARrwDqG4B64SciVEn7RUgmR+qQ12No=";
   };
 
   build-system = [ setuptools ];
