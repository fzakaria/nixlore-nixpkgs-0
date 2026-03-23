From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] peerflix-server: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:13 +0000
Message-ID: <502861.patch.49d57640d947@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/49d57640d9479381796ee902497a3c9d056b2c12
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peerflix-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/peerflix-server/package.nix b/pkgs/by-name/pe/peerflix-server/package.nix
index e5eb96990a43..b1852f4dac8f 100644
--- a/pkgs/by-name/pe/peerflix-server/package.nix
+++ b/pkgs/by-name/pe/peerflix-server/package.nix
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     description = "Streaming torrent client for Node.js with web ui";
     homepage = "https://github.com/asapach/peerflix-server";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "peerflix-server";
   };
 })
