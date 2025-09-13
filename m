From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] diagrams-builder: set version
Date: Sat, 13 Sep 2025 22:50:09 +0000
Message-ID: <442761.patch.754b53c0f5ed@nixpkgs.nixlore.dev>
In-Reply-To: <442761@nixpkgs.nixlore.dev>
References: <442761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442761/commits/754b53c0f5ed49753a27488a138b947e5858ee83
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/diagrams-builder/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/diagrams-builder/default.nix b/pkgs/tools/graphics/diagrams-builder/default.nix
index 132b840c20db..85a540fc3251 100644
--- a/pkgs/tools/graphics/diagrams-builder/default.nix
+++ b/pkgs/tools/graphics/diagrams-builder/default.nix
@@ -50,7 +50,8 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "diagrams-builder";
+  pname = "diagrams-builder";
+  inherit (diagrams-builder) version;
 
   nativeBuildInputs = [ makeWrapper ];
 
