From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-cov: add myself as maintainer
Date: Sun, 15 Nov 2026 03:50:23 +0000
Message-ID: <588460.patch.c77ab4fbb1c7@nixpkgs.nixlore.dev>
In-Reply-To: <588460@nixpkgs.nixlore.dev>
References: <588460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588460/commits/c77ab4fbb1c756cb17246de2e71d51b5d719a8ef
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw there are no maintainers for this package, thought I'd add myself
here.
---
 pkgs/development/python-modules/pytest-cov/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-cov/default.nix b/pkgs/development/python-modules/pytest-cov/default.nix
index 1c2c8779b777..50a5748885c6 100644
--- a/pkgs/development/python-modules/pytest-cov/default.nix
+++ b/pkgs/development/python-modules/pytest-cov/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pytest-dev/pytest-cov";
     changelog = "https://github.com/pytest-dev/pytest-cov/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jfly ];
   };
 }
