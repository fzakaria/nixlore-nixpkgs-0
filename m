From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dropbear: adopt package
Date: Tue, 07 Jul 2026 20:49:18 +0000
Message-ID: <539382.patch.f3eb3e922bd3@nixpkgs.nixlore.dev>
In-Reply-To: <539382@nixpkgs.nixlore.dev>
References: <539382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539382/commits/f3eb3e922bd37dd2b71bdc9fc6bc9dbf99c34885
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer
---
 pkgs/by-name/dr/dropbear/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index c0bc1d7333a8..6cd5364963f4 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://matt.ucc.asn.au/dropbear/releases";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
