From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] jank: fix rev to be tag
Date: Sat, 18 Jul 2026 04:18:18 +0000
Message-ID: <543118.patch.4410653aa144@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/4410653aa144ab0e624be4e3d2f682f256f084ea
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SandaruKasa <SandaruKasa@ya.ru>
---
 pkgs/by-name/ja/jank/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index e810409cdecf..b33c8dcdaa3b 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -29,7 +29,7 @@ let
   zstd-src = fetchFromGitHub {
     owner = "facebook";
     repo = "zstd";
-    rev = "v1.5.7";
+    tag = "v1.5.7";
     hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
   };
 in
