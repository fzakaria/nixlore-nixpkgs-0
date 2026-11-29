From: "evolve" <evolve@imp-network.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugin.audiomuseai: v10 -> v12
Date: Sun, 29 Nov 2026 11:38:40 +0000
Message-ID: <594993.patch.fac8d9720965@nixpkgs.nixlore.dev>
In-Reply-To: <594993@nixpkgs.nixlore.dev>
References: <594993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594993/commits/fac8d97209652d9c1445e8f91fbfd62620d5b7e0
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
index 118fc6790c70..c77ab498f08a 100644
--- a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
@@ -5,13 +5,13 @@
 }:
 buildNavidromeGoPlugin (finalAttrs: {
   pname = "audiomuseai";
-  version = "10";
+  version = "12";
 
   src = fetchFromGitHub {
     owner = "NeptuneHub";
     repo = "AudioMuse-AI-NV-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nsutpiatfjwg3cruzz8Np6xEFm78Ea64B2e3zmaZu40=";
+    hash = "sha256-T+41xeeX4ioz8320cM4ccdjVoORX68cKX1U7jpAB5ao=";
   };
 
   vendorHash = "sha256-mXes+doBSa5kcfHp1cuzTz30wnyyPN7NLC0iOSL8FDo=";
