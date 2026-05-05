From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/93] clash-verge-rev.unwrapped: remove superflous pname usage
Date: Tue, 05 May 2026 18:04:49 +0000
Message-ID: <516961.patch.26091f7f605a@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/26091f7f605afffb818e07edfb219592c523b78d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 7acef8fcb848..262febb5ae92 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -27,7 +27,7 @@
 }:
 rustPlatform.buildRustPackage {
   inherit version src meta;
-  pname = "${pname}-unwrapped";
+  pname = "clash-verge-rev-unwrapped";
 
   cargoHash = vendor-hash;
 
