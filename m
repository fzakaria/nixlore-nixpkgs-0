From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.ex_doc: 0.40.4 -> 0.40.5
Date: Fri, 20 Nov 2026 14:30:48 +0000
Message-ID: <590881.patch.567d41e07729@nixpkgs.nixlore.dev>
In-Reply-To: <590881@nixpkgs.nixlore.dev>
References: <590881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590881/commits/567d41e07729e225d8feca79a9333bca4cc8c8f1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elixir-lang/ex_doc/blob/v0.40.5/CHANGELOG.md
---
 pkgs/development/beam-modules/ex_doc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/ex_doc/default.nix b/pkgs/development/beam-modules/ex_doc/default.nix
index 7c1013ae6768..04b0888db9b6 100644
--- a/pkgs/development/beam-modules/ex_doc/default.nix
+++ b/pkgs/development/beam-modules/ex_doc/default.nix
@@ -8,12 +8,12 @@
 
 mixRelease (finalAttrs: {
   pname = "ex_doc";
-  version = "0.40.4";
+  version = "0.40.5";
   src = fetchFromGitHub {
     owner = "elixir-lang";
     repo = "${finalAttrs.pname}";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wDdBjq62TX8m50LeszMx4f8nlUeMgElpKZ3imHNq7Hs=";
+    hash = "sha256-1TDR90T+PhGlZls31r9HvUTuZwZJZhAJaTQC29l65C4=";
   };
 
   escriptBinName = "ex_doc";
