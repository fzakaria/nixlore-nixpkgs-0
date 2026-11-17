From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zlcompressor: add meta.changelog
Date: Tue, 17 Nov 2026 12:14:27 +0000
Message-ID: <589490.patch.6374fea4b253@nixpkgs.nixlore.dev>
In-Reply-To: <589490@nixpkgs.nixlore.dev>
References: <589490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589490/commits/6374fea4b2533c496c7758805f29be8a81efb6a0
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/zl/zlcompressor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 99699715fa18..612bf0897f42 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -127,6 +127,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://zl-audio.github.io/plugins/zlcompressor/";
+    changelog = "https://github.com/ZL-Audio/ZLCompressor/releases/tag/${finalAttrs.version}";
     description = "Versatile compressor plugin for VST3, LV2 and standalone";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
