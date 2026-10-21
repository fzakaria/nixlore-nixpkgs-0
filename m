From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.http-sf: 1.3.1 -> 1.4.0
Date: Wed, 21 Oct 2026 23:22:50 +0000
Message-ID: <577107.patch.38d858296cc1@nixpkgs.nixlore.dev>
In-Reply-To: <577107@nixpkgs.nixlore.dev>
References: <577107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577107/commits/38d858296cc1bae41b7ec724fe0cc0d9aa868d6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/http-sf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/http-sf/default.nix b/pkgs/development/python-modules/http-sf/default.nix
index fdb103cdfc62..1ceb7dcb6225 100644
--- a/pkgs/development/python-modules/http-sf/default.nix
+++ b/pkgs/development/python-modules/http-sf/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "http-sf";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mnot";
     repo = "http-sf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m9cmP7ikVDA72DAGtgn5E4WDP1BGmmKPrJbB7cYjBQo=";
+    hash = "sha256-d1GX2pVLoY9eT4wzwdCeJRwmP30MI3xpocZFH/WEnQ8=";
   };
 
   build-system = [ setuptools ];
