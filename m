From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gitea: 1.26.3 -> 1.26.4
Date: Sun, 21 Jun 2026 15:58:50 +0000
Message-ID: <533951.patch.4214ef23cde4@nixpkgs.nixlore.dev>
In-Reply-To: <533951@nixpkgs.nixlore.dev>
References: <533951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533951/commits/4214ef23cde4f2c0d9866ea231bf0226667e7e37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/go-gitea/gitea/releases/tag/v1.26.4
Diff: https://github.com/go-gitea/gitea/compare/v1.26.3...v1.26.4
(cherry picked from commit f79a4fc2b37046319f7946e806d534ebb3eab3e7)
---
 pkgs/by-name/gi/gitea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index 8a5860801dc6..b47378750a1d 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -51,13 +51,13 @@ let
 in
 buildGoModule rec {
   pname = "gitea";
-  version = "1.26.3";
+  version = "1.26.4";
 
   src = fetchFromGitHub {
     owner = "go-gitea";
     repo = "gitea";
     tag = "v${gitea.version}";
-    hash = "sha256-61iW27pYwbEXV3W72IsPNVFD05/XpMLyPbseZzW6OG0=";
+    hash = "sha256-xfLhiQMygYKgSMrvmH2V/LIMeaA4ovOeUDT4RUwhvgo=";
   };
 
   proxyVendor = true;
