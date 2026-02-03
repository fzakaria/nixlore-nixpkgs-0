From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfreebuds: set pname
Date: Tue, 03 Feb 2026 22:24:20 +0000
Message-ID: <486715.patch.d6faa98b8f33@nixpkgs.nixlore.dev>
In-Reply-To: <486715@nixpkgs.nixlore.dev>
References: <486715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486715/commits/d6faa98b8f33b77a75fd22b077a7fcb58bb4c11e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfreebuds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
index abb348f91dd8..295c6ccafbf5 100644
--- a/pkgs/by-name/op/openfreebuds/package.nix
+++ b/pkgs/by-name/op/openfreebuds/package.nix
@@ -7,7 +7,7 @@
   qt6Packages,
 }:
 python3Packages.buildPythonApplication rec {
-  name = "openfreebuds";
+  pname = "openfreebuds";
   version = "0.17.1";
 
   src = fetchFromGitHub {
