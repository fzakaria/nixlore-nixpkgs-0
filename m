From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darkice: add myself as maintainer
Date: Thu, 15 Jan 2026 09:20:05 +0000
Message-ID: <480307.patch.d8bd36000a8d@nixpkgs.nixlore.dev>
In-Reply-To: <480307@nixpkgs.nixlore.dev>
References: <480307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480307/commits/d8bd36000a8d29375458d0a7038961fa071dbc22
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkice/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/darkice/package.nix b/pkgs/by-name/da/darkice/package.nix
index 1a6a8e94226e..6561f537bb3e 100644
--- a/pkgs/by-name/da/darkice/package.nix
+++ b/pkgs/by-name/da/darkice/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://darkice.org/";
     description = "Live audio streamer";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ikervagyok ];
+    maintainers = with lib.maintainers; [
+      ikervagyok
+      l33tname
+    ];
   };
 })
