From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nptyping: enable __structuredAttrs
Date: Wed, 10 Jun 2026 22:04:53 +0000
Message-ID: <530526.patch.3f41b4ad3d93@nixpkgs.nixlore.dev>
In-Reply-To: <530526@nixpkgs.nixlore.dev>
References: <530526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530526/commits/3f41b4ad3d935efb3081d06a6f47d3d23bcae2c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42ff000fc12863b5bd1bec30310d12d469730d72)
---
 pkgs/development/python-modules/nptyping/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
index ad055fa719d0..1038976a57b1 100644
--- a/pkgs/development/python-modules/nptyping/default.nix
+++ b/pkgs/development/python-modules/nptyping/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.5.0";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ramonhagenaars";
     repo = "nptyping";
