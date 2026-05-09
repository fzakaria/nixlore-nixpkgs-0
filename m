From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] constructium: 2026-04-12 -> 2026-09-21
Date: Sat, 09 May 2026 06:43:22 +0000
Message-ID: <518288.patch.d9550d537aab@nixpkgs.nixlore.dev>
In-Reply-To: <518288@nixpkgs.nixlore.dev>
References: <518288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518288/commits/d9550d537aab1c0c3263bfb62d7359bba9403e99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/open-relay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/open-relay/default.nix b/pkgs/data/fonts/open-relay/default.nix
index 7ba7ecca9749..310461aab4db 100644
--- a/pkgs/data/fonts/open-relay/default.nix
+++ b/pkgs/data/fonts/open-relay/default.nix
@@ -11,13 +11,13 @@ let
     { directory, meta }:
     stdenvNoCC.mkDerivation (finalAttrs: {
       pname = "open-relay-${name}";
-      version = "2026-04-12";
+      version = "2026-09-21";
 
       src = fetchFromGitHub {
         owner = "kreativekorp";
         repo = "open-relay";
         tag = finalAttrs.version;
-        hash = "sha256-UI3JP/5Os7xWB07dwlEpWuDMG1awpsOr0itmZpxGtyg=";
+        hash = "sha256-1xNZHN0WaQQ/HYsDrq1JEsybMLTcsqJUJIvMnJCYSV8=";
       };
 
       sourceRoot = "${finalAttrs.src.name}/${directory}";
