From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlfmt: 1.8.0 -> 1.9.0
Date: Thu, 19 Nov 2026 00:49:34 +0000
Message-ID: <590181.patch.49a95c05735d@nixpkgs.nixlore.dev>
In-Reply-To: <590181@nixpkgs.nixlore.dev>
References: <590181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590181/commits/49a95c05735d264e1fb453d7b6b0ebe6654e9c00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlfmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
index 1a6581cc4d70..52419d93a518 100644
--- a/pkgs/development/beam-modules/erlfmt/default.nix
+++ b/pkgs/development/beam-modules/erlfmt/default.nix
@@ -7,13 +7,13 @@
 
 rebar3Relx rec {
   pname = "erlfmt";
-  version = "1.8.0";
+  version = "1.9.0";
   releaseType = "escript";
 
   src = fetchFromGitHub {
     owner = "WhatsApp";
     repo = "erlfmt";
-    hash = "sha256-0guZxRStVHnUCh9+tmP+/FzgZF+TUgB2oCZu+P4FJBs=";
+    hash = "sha256-uiZawnGyHqqp0RKPh6et84+0jehII0ou0xcw2PDNh8g=";
     tag = "v${version}";
   };
 
