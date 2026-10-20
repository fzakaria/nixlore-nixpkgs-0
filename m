From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarts: 0.1.26 -> 0.1.27
Date: Tue, 20 Oct 2026 08:59:08 +0000
Message-ID: <576300.patch.24cc41d18638@nixpkgs.nixlore.dev>
In-Reply-To: <576300@nixpkgs.nixlore.dev>
References: <576300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576300/commits/24cc41d18638aaf60e954ee5c9c03f3f99af0d66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
index 10a39352f403..02fe4ad9ade4 100644
--- a/pkgs/by-name/ta/tarts/package.nix
+++ b/pkgs/by-name/ta/tarts/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tarts";
-  version = "0.1.26";
+  version = "0.1.27";
 
   src = fetchFromGitHub {
     owner = "oiwn";
     repo = "tarts";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IhK74R43ylJqT7eESY/ko/0+PfvJeJav/lERrVM0ZOA=";
+    hash = "sha256-usGipUUUIZUxTzNSiq0Dv/g5oFgRJMmLUzbaIAWojws=";
   };
 
-  cargoHash = "sha256-gMifRr9cTLIOz6jbjYDUS/JQJL/lOfYzt8w0PT9+Q+M=";
+  cargoHash = "sha256-RR+mjmHotlVrBVUMoGKIrEchWwIDarqhSsjLp8NbOBQ=";
 
   meta = {
     description = "Screen saves and visual effects for your terminal";
