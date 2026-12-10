From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webdav: 5.18.0 -> 6.0.0
Date: Thu, 10 Dec 2026 01:43:32 +0000
Message-ID: <600119.patch.941515922231@nixpkgs.nixlore.dev>
In-Reply-To: <600119@nixpkgs.nixlore.dev>
References: <600119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600119/commits/941515922231c797b83c20b1df1ab2f7d4a2aca6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacdias/webdav/compare/v5.18.0...v6.0.0

Changelog: https://github.com/hacdias/webdav/releases/tag/v6.0.0
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 pkgs/by-name/we/webdav/package.nix                | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..fe9bf35ad46a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,8 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index e3751ab73117..ba3ea6f2a875 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "webdav";
-  version = "5.18.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sG3q81B9Nj6dcCDWUiHG1f0k35Of5jcnTyKPMIWBCJE=";
+    hash = "sha256-uB2pTOTNKA1T+wmZCOtVOl+rSlTeeE+FK/rM2r1/BXQ=";
   };
 
-  vendorHash = "sha256-j6SnaYOloE7l684DI9KyqPASbOuvq7DJN8IYNmm9GNg=";
+  vendorHash = "sha256-CBNyrCmE1gGzG+z9HvkLl9vbpQm85IO6hbA1BjHIKxg=";
 
   __darwinAllowLocalNetworking = true;
 
