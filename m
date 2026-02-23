From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam26Packages.erlfmt: 1.7.0 -> 1.8.0
Date: Mon, 23 Feb 2026 15:06:36 +0000
Message-ID: <493355.patch.4ded0986911f@nixpkgs.nixlore.dev>
In-Reply-To: <493355@nixpkgs.nixlore.dev>
References: <493355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493355/commits/4ded0986911f3080bd4db5d3009839410819a77a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlfmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
index 0108e42710fe..4e848c51e551 100644
--- a/pkgs/development/beam-modules/erlfmt/default.nix
+++ b/pkgs/development/beam-modules/erlfmt/default.nix
@@ -6,13 +6,13 @@
 
 rebar3Relx rec {
   pname = "erlfmt";
-  version = "1.7.0";
+  version = "1.8.0";
   releaseType = "escript";
 
   src = fetchFromGitHub {
     owner = "WhatsApp";
     repo = "erlfmt";
-    hash = "sha256-bljqWqpzAPP7+cVA3F+vXoUzUFzD4zXpUl/4XmMypB4=";
+    hash = "sha256-0guZxRStVHnUCh9+tmP+/FzgZF+TUgB2oCZu+P4FJBs=";
     tag = "v${version}";
   };
 
