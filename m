From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] navidromePlugins.lyrics-plugin: 8.1.0 -> 9.2.0
Date: Tue, 10 Nov 2026 12:49:52 +0000
Message-ID: <586076.patch.8a9f5cd222e2@nixpkgs.nixlore.dev>
In-Reply-To: <586076@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076/commits/8a9f5cd222e23b33c9fb5aa76fd9fece7d659c6e
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix b/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
index f274ed3130ad..659ab640891d 100644
--- a/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
@@ -7,16 +7,16 @@
 buildNavidromeRustPlugin (finalAttrs: {
   pname = "lyrics-plugin";
   bundleName = "nd-lyrics";
-  version = "8.1.0";
+  version = "9.2.0";
 
   src = fetchFromGitHub {
     owner = "J0R6IT0";
     repo = "navidrome-lyrics-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VSy8W1kkAIk+xidd7fCMmhlvnadF7vXOPRtPNNMXu3s=";
+    hash = "sha256-5VSgNxjHLiXWdnWHpAmSKC5WSRsrV3XfT4Pqj3VRPfs=";
   };
 
-  cargoHash = "sha256-TWI0u0oXj4/OdsXut2HXitGt0UmBcUUfOfhR1pkgW54=";
+  cargoHash = "sha256-p1cv18z+Bgqz7Z7DHFv2bJ2VdTVInfi7bDIO5pqp2X8=";
 
   meta = {
     changelog = "https://github.com/J0R6IT0/navidrome-lyrics-plugin/releases/tag/v${finalAttrs.version}";
