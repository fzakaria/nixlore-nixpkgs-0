From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx.rustscheds: aarch64-linux is good
Date: Wed, 29 Jul 2026 07:32:51 +0000
Message-ID: <546999.patch.70d4a02bd96f@nixpkgs.nixlore.dev>
In-Reply-To: <546999@nixpkgs.nixlore.dev>
References: <546999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546999/commits/70d4a02bd96f21c3ef940fbd141635136baa0385
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d010c79c3c2ae076eb5cd32e51cd797c201c79c)
---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 42d8e672d7e0..809277cd53d1 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -114,7 +114,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/sched-ext/scx/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    badPlatforms = [ "aarch64-linux" ];
     maintainers = with lib.maintainers; [
       johnrtitor
       Gliczy
