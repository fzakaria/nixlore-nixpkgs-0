From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 5.8.7 -> 5.8.8
Date: Tue, 06 Oct 2026 22:31:32 +0000
Message-ID: <571092.patch.81aca0d260cb@nixpkgs.nixlore.dev>
In-Reply-To: <571092@nixpkgs.nixlore.dev>
References: <571092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571092/commits/81aca0d260cbdda2de598b6573e329898b53d4fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/podman-container-tools/podman/compare/v5.8.7...v5.8.8

Changelog: https://github.com/podman-container-tools/podman/blob/v5.8.8/RELEASE_NOTES.md
(cherry picked from commit 790be6af31aa795a8e861f6c25af181d53df72d2)
---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 33df438449d5..0eb18959fbbd 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -42,13 +42,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "5.8.7";
+  version = "5.8.8";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E13EjBqCK/ABVxWJSZKn6vqpYXjTqqoBR5N7YnOqURI=";
+    hash = "sha256-fl2/HyUh2EBbSw6O50H04Bltu2ZNF1Fay9XNNzKVpSE=";
   };
 
   patches = [
