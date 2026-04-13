From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yggdrasil-ng: new maintainer `malik`
Date: Mon, 13 Apr 2026 09:18:59 +0000
Message-ID: <509493.patch.9f06abd07626@nixpkgs.nixlore.dev>
In-Reply-To: <509493@nixpkgs.nixlore.dev>
References: <509493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509493/commits/9f06abd0762647ecdd83411b977a8f8c4c578661
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil-ng/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yg/yggdrasil-ng/package.nix b/pkgs/by-name/yg/yggdrasil-ng/package.nix
index dd4340d8a8d9..7af423a0b2de 100644
--- a/pkgs/by-name/yg/yggdrasil-ng/package.nix
+++ b/pkgs/by-name/yg/yggdrasil-ng/package.nix
@@ -23,6 +23,9 @@ rustPlatform.buildRustPackage (oldAttrs: {
     description = "Yggdrasil Network rewritten in Rust";
     homepage = "https://github.com/Revertron/Yggdrasil-ng";
     license = with lib.licenses; [ mpl20 ];
-    maintainers = with lib.maintainers; [ r4v3n6101 ];
+    maintainers = with lib.maintainers; [
+      r4v3n6101
+      malik
+    ];
   };
 })
