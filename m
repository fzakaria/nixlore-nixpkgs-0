From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixup, add release notes
Date: Mon, 21 Jul 2025 15:16:27 +0000
Message-ID: <427176.patch.3cd4cce6a7d9@nixpkgs.nixlore.dev>
In-Reply-To: <427176@nixpkgs.nixlore.dev>
References: <427176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427176/commits/3cd4cce6a7d9d585925f02b24e4244cb0517088e
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 doc/release-notes/rl-2511.section.md | 2 ++
 pkgs/by-name/me/mealie/package.nix   | 1 +
 2 files changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2e54b34da408..8e3e0b942826 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -80,6 +80,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `mealie` has been updated to 3.0.1: This update introduces breaking changes in some API endpoints (see the [release changelog](https://github.com/mealie-recipes/mealie/releases/tag/v3.0.0))
+
 ### Breaking changes {#sec-nixpkgs-release-25.11-lib-breaking}
 
 - `reaction` has been updated to version 2, which includes some breaking changes.
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 2c3111d2725f..7dfb672abb12 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -55,6 +55,7 @@ in pythonpkgs.buildPythonApplication rec {
       orjson
       paho-mqtt
       pillow-heif
+      psycopg2
       pydantic-settings
       pyhumps
       pyjwt
