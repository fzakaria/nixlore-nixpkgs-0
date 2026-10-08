From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.8.1 -> 3.8.3
Date: Thu, 08 Oct 2026 07:08:50 +0000
Message-ID: <571626.patch.94feb961336a@nixpkgs.nixlore.dev>
In-Reply-To: <571626@nixpkgs.nixlore.dev>
References: <571626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571626/commits/94feb961336a0b0c595d323c56ee2217407eeb69
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/v3.8.1...v3.8.3

Changelog: https://github.com/Kozea/Radicale/blob/v3.8.3/CHANGELOG.md
---
 pkgs/by-name/ra/radicale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 3c86aff71d89..a7bf97eac03c 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "radicale";
-  version = "3.8.1";
+  version = "3.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-457vXuaj+55bK4irqtzcUrbPdZY0JGAo6c1X/6QMojA=";
+    hash = "sha256-yhmsUN9hSKPpKN9UFOpCKV/AnYcC6SgtPzgthra7/aY=";
   };
 
   build-system = with python3.pkgs; [
