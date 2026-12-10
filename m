From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx-sh: 0.0.18 -> 0.0.20
Date: Thu, 10 Dec 2026 06:10:54 +0000
Message-ID: <600178.patch.9670fd2bc1f3@nixpkgs.nixlore.dev>
In-Reply-To: <600178@nixpkgs.nixlore.dev>
References: <600178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600178/commits/9670fd2bc1f3823d7d5d9067824d3a44c4edf703
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fx/fx-sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
index 42081faa73e7..e23edf2b2ab5 100644
--- a/pkgs/by-name/fx/fx-sh/package.nix
+++ b/pkgs/by-name/fx/fx-sh/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fx-sh";
-  version = "0.0.18";
+  version = "0.0.20";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "fx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4fO/tDl1BwP1ZMFx2s9GK/vBd74dGe8KDdN6B5/+A2E=";
+    hash = "sha256-zZLMPM8X0vvn7I+EpsQ0wkH0IvB0QYGuAXsxk1qyAWs=";
   };
 
   strictDeps = true;
