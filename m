From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudflare-warp: add meta.changelog
Date: Mon, 06 Oct 2025 18:10:13 +0000
Message-ID: <449215.patch.fc2d48332bc6@nixpkgs.nixlore.dev>
In-Reply-To: <449215@nixpkgs.nixlore.dev>
References: <449215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449215/commits/fc2d48332bc622c09f8ed8dae90cc621e7272acb
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This URL is suitable for the changelog because the updateScript uses
this document as its source.

Follow-up to 50d0fb94715763ad5ac809a04e1cf92c10bd3b28
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 1b325a4b427c..03748090ae21 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -163,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/cloudflare/cloudflare-docs/blob/production/src/content/warp-releases/linux/ga/${finalAttrs.version}.0.yaml";
     description =
       "Replaces the connection between your device and the Internet with a modern, optimized, protocol"
       + lib.optionalString headless " (headless version)";
