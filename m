From: "Pier" <491172+plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/sy/sysd-manager/package.nix
Date: Mon, 10 Aug 2026 00:03:08 +0000
Message-ID: <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
In-Reply-To: <550950@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950/commits/5b5962bc0e97bb4301b8680d3d7408a917627cd5
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/sy/sysd-manager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
index 6ba4962c423e..b2ea82c250c9 100644
--- a/pkgs/by-name/sy/sysd-manager/package.nix
+++ b/pkgs/by-name/sy/sysd-manager/package.nix
@@ -96,6 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "A systemd GUI to manage service, timer, socket and other units.";
     homepage = "https://github.com/plrigaux/sysd-manager";
+    changelog = "https://github.com/plrigaux/sysd-manager/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ plrigaux ];
     platforms = lib.platforms.linux;
