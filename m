From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: fix source hash
Date: Sat, 24 Oct 2026 16:59:02 +0000
Message-ID: <578388.patch.9e831b95dc57@nixpkgs.nixlore.dev>
In-Reply-To: <578388@nixpkgs.nixlore.dev>
References: <578388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578388/commits/9e831b95dc57d1fe7f99b018cae399bcb1ceb05e
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

analog seems to have updated ltspice again without bumping version
---
 pkgs/by-name/lt/ltspice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
index 71de42732b57..6f7b221699fa 100644
--- a/pkgs/by-name/lt/ltspice/package.nix
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "26.1.1";
   src = fetchurl {
     url = "https://ltspice.analog.com/download/${finalAttrs.version}/LTspice64.msi";
-    hash = "sha256-IQxrgX5kcwhBGWlSzWj9HmkMlzwCou+EsE8k92qU9EY=";
+    hash = "sha256-8iFj8VQg5DotXGZEDgOO8DGp8BmhgfOWuV7c717rw1c=";
   };
   dontUnpack = true;
   dontConfigure = true;
