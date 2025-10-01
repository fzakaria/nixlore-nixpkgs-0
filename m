From: "Austin Eschweiler" <8880292+Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] swap rev for tag
Date: Wed, 01 Oct 2025 02:12:16 +0000
Message-ID: <447626.patch.c6e9f7fe6519@nixpkgs.nixlore.dev>
In-Reply-To: <447626@nixpkgs.nixlore.dev>
References: <447626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447626/commits/c6e9f7fe6519fff0ee6d74c8aaa3383e0a04c300
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/tt/tts-mod-vault/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
index c0aa7d6ca55a..d29c758961c6 100644
--- a/pkgs/by-name/tt/tts-mod-vault/package.nix
+++ b/pkgs/by-name/tt/tts-mod-vault/package.nix
@@ -11,7 +11,7 @@ flutter329.buildFlutterApplication rec {
   src = fetchFromGitHub {
     owner = "markomijic";
     repo = "TTS-Mod-Vault";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-BTs+4QeyVJeg415uiNXww8twQwUInHfB8voWJjeVs20=";
   };
 
