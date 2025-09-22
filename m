From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.semver: add other platforms
Date: Mon, 22 Sep 2025 14:22:29 +0000
Message-ID: <445233.patch.1c8f065f6488@nixpkgs.nixlore.dev>
In-Reply-To: <445233@nixpkgs.nixlore.dev>
References: <445233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445233/commits/1c8f065f6488a8b34973b3bf765a8a85b03bef8a
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/semver.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/shells/nushell/plugins/semver.nix b/pkgs/shells/nushell/plugins/semver.nix
index 531f78df8176..a499e201e4dc 100644
--- a/pkgs/shells/nushell/plugins/semver.nix
+++ b/pkgs/shells/nushell/plugins/semver.nix
@@ -27,6 +27,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ koffydrop ];
     mainProgram = "nu_plugin_semver";
-    platforms = lib.platforms.linux;
   };
 })
