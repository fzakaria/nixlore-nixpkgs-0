From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bezier: set pname
Date: Mon, 02 Feb 2026 20:59:42 +0000
Message-ID: <486381.patch.b2d8ccbb0eec@nixpkgs.nixlore.dev>
In-Reply-To: <486381@nixpkgs.nixlore.dev>
References: <486381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486381/commits/b2d8ccbb0eec6b1f5f76e2a7b4b22dd8a50d0fe6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bezier/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
index 13ef41aa96dc..b1ec0befc93b 100644
--- a/pkgs/development/python-modules/bezier/default.nix
+++ b/pkgs/development/python-modules/bezier/default.nix
@@ -15,7 +15,7 @@
   nix-update-script,
 }:
 buildPythonPackage rec {
-  name = "bezier";
+  pname = "bezier";
   version = "2024.6.20";
   src = fetchFromGitHub {
     owner = "dhermes";
