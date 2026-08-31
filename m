From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-backoff: 2.4.0 -> 3.0.0
Date: Mon, 31 Aug 2026 20:40:10 +0000
Message-ID: <558537.patch.ca173cfec8ab@nixpkgs.nixlore.dev>
In-Reply-To: <558537@nixpkgs.nixlore.dev>
References: <558537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558537/commits/ca173cfec8ab79c4568dbc7db878d78e22bf16b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-backoff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-backoff/default.nix b/pkgs/development/python-modules/python-backoff/default.nix
index 33b601ecdf7d..1f885be78edc 100644
--- a/pkgs/development/python-modules/python-backoff/default.nix
+++ b/pkgs/development/python-modules/python-backoff/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-backoff";
-  version = "2.4.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-backoff";
     repo = "backoff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qrPlszLO5eSYjZi638yH2hUV5zASgzMmiGKsEKGlLEA=";
+    hash = "sha256-y/L27SVOktR1FemVrCgrY1s28t8OxZ7rKqOB7zz8TC8=";
   };
 
   build-system = [ hatchling ];
