From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: add nyanloutre as maintainer
Date: Fri, 05 Jun 2026 06:56:44 +0000
Message-ID: <528239.patch.55183d514649@nixpkgs.nixlore.dev>
In-Reply-To: <528239@nixpkgs.nixlore.dev>
References: <528239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528239/commits/55183d514649029a480c2a9c1a78a7fd6149ed75
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index c1adb44edcc2..1b55b65e01b3 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -248,6 +248,7 @@ stdenv.mkDerivation (finalAttrs: {
         * Full encryption, DHT, and PEX support
     '';
     homepage = "https://www.transmissionbt.com/";
+    maintainers = with lib.maintainers; [ nyanloutre ];
     license = with lib.licenses; [
       gpl2Plus
       mit
