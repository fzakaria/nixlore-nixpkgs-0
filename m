From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] x2goclient: drop unused phonon dependency
Date: Sun, 26 Apr 2026 12:57:13 +0000
Message-ID: <513691.patch.d026e28a9440@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/d026e28a944097542490b8de40cd084494e5ed88
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x2goclient/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/x2/x2goclient/package.nix b/pkgs/by-name/x2/x2goclient/package.nix
index 623e5aec9e0f..99073bcc7865 100644
--- a/pkgs/by-name/x2/x2goclient/package.nix
+++ b/pkgs/by-name/x2/x2goclient/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     cups
     libxpm
     libssh
-    libsForQt5.phonon
     libsForQt5.qtbase
     libsForQt5.qtsvg
     libsForQt5.qttools
