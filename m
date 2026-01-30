From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail-localize: 1.12.2 -> 1.13
Date: Fri, 30 Jan 2026 10:24:32 +0000
Message-ID: <485282.patch.00b7082405ff@nixpkgs.nixlore.dev>
In-Reply-To: <485282@nixpkgs.nixlore.dev>
References: <485282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485282/commits/00b7082405ff11c3ae802aa38bedc2ea68a2f521
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wagtail-localize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
index 70d1be1957a9..2b22e924a455 100644
--- a/pkgs/development/python-modules/wagtail-localize/default.nix
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "wagtail-localize";
-  version = "1.12.2";
+  version = "1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "wagtail-localize";
     owner = "wagtail";
     tag = "v${version}";
-    hash = "sha256-DY3owyxJrEPMP4Lfrcyo48gg6be25xSbv87BxW5sPE4=";
+    hash = "sha256-JhLfrK4CBdTR85JuAjf9vGByQVgCIYT3IrM6AYxxNTE=";
   };
 
   build-system = [ flit-core ];
