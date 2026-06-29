From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] package
Date: Mon, 29 Jun 2026 12:52:10 +0000
Message-ID: <536646.patch.c70cb350c588@nixpkgs.nixlore.dev>
In-Reply-To: <536646@nixpkgs.nixlore.dev>
References: <536646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536646/commits/c70cb350c5888fd0bf1b6b2f0b0fca59c401b752
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-netzservice-swka-exporter/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix b/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
index 764df2a8dfe7..78cff48afae1 100644
--- a/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
@@ -11,13 +11,13 @@ let
     owner = "onny";
     repo = "netzservice-swka-exporter";
     # rev = "v${version}";
-    rev = "9297b7bb7e08f0bf66a94ef0ce9c0eb1a8e4c29b";
-    hash = "sha256-FVoPSY5emWU//0hSkAvMbhK1IUB9H44XcpMN8NVmcNw=";
+    rev = "0a72845fb2ce432ae1340af11c84a2586b273fa8";
+    hash = "sha256-+Oqjh210mGul8yr+msKnfSMsTIGk7hLeAy6fiF17cac=";
   };
 in
 buildGoModule {
   pname = "prometheus-netzservice-swka-exporter";
-  vendorHash = "sha256-IDFdB86/pL3TiHjRdk/4+PR9XbV0/8EApAHU071DfRI=";
+  vendorHash = "sha256-ndX80xhz/KpOJh/vvRpM7oWPL5m8mNdrmvY1ssUN5io=";
   inherit src version;
 
   ldflags = [
