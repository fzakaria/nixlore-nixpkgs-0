From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cometx: 3.6.10 -> 3.6.11
Date: Mon, 12 Oct 2026 20:14:07 +0000
Message-ID: <573347.patch.5f6626b4f4eb@nixpkgs.nixlore.dev>
In-Reply-To: <573347@nixpkgs.nixlore.dev>
References: <573347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573347/commits/5f6626b4f4eb55a673e8de278bcc56f13cd134ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cometx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cometx/default.nix b/pkgs/development/python-modules/cometx/default.nix
index 12efee6c3e31..31eab739194c 100644
--- a/pkgs/development/python-modules/cometx/default.nix
+++ b/pkgs/development/python-modules/cometx/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cometx";
-  version = "3.6.10";
+  version = "3.6.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "comet-ml";
     repo = "cometx";
     tag = finalAttrs.version;
-    hash = "sha256-JOyeIbbTJ3nFHFxratOyBF50f8QGP5XSn+dKa02S+8s=";
+    hash = "sha256-NVgH0s/Fx4aetnLjKJYaUiuPXccr/YAfcya/ZcED2gU=";
   };
 
   build-system = [ setuptools ];
