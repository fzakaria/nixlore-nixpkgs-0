From: "evolve" <evolve@imp-network.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugin.audiomuseai: v8 -> v10
Date: Thu, 24 Sep 2026 18:43:27 +0000
Message-ID: <566599.patch.a2c68d1a3bdb@nixpkgs.nixlore.dev>
In-Reply-To: <566599@nixpkgs.nixlore.dev>
References: <566599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566599/commits/a2c68d1a3bdba3953f3e9c05016eede5933dcb2e
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
index 0cfc6385ba3e..118fc6790c70 100644
--- a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
@@ -5,13 +5,13 @@
 }:
 buildNavidromeGoPlugin (finalAttrs: {
   pname = "audiomuseai";
-  version = "8";
+  version = "10";
 
   src = fetchFromGitHub {
     owner = "NeptuneHub";
     repo = "AudioMuse-AI-NV-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WyobjyadD9IcY6mFYhCmuQgLbnoHpDoiLfINNfKmQM8=";
+    hash = "sha256-nsutpiatfjwg3cruzz8Np6xEFm78Ea64B2e3zmaZu40=";
   };
 
   vendorHash = "sha256-mXes+doBSa5kcfHp1cuzTz30wnyyPN7NLC0iOSL8FDo=";
