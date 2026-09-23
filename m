From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] miniupnpd: add a changelog link
Date: Wed, 23 Sep 2026 14:48:44 +0000
Message-ID: <566225.patch.7f0c0cf8ad50@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/7f0c0cf8ad5013706d0369287799421929847409
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 2e03182ccc6c..c0f6393be63c 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://miniupnp.tuxfamily.org/";
     description = "Daemon that implements the UPnP Internet Gateway Device (IGD) specification";
+    changelog = "https://github.com/miniupnp/miniupnp/blob/master/miniupnpd/Changelog.txt";
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd3;
     mainProgram = "miniupnpd";
