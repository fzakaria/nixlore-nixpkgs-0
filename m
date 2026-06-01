From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] samba: add python3Packages.cryptography for basic samba-tool functionality
Date: Mon, 01 Jun 2026 05:16:38 +0000
Message-ID: <526619.patch.4a51df27a28f@nixpkgs.nixlore.dev>
In-Reply-To: <526619@nixpkgs.nixlore.dev>
References: <526619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526619/commits/4a51df27a28ffbec027cd4b52ee8241b7d1e0c75
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birkb@users.noreply.github.com>
---
 pkgs/servers/samba/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 22f9cbf3aba3..77a6963eb748 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -284,6 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
   pythonPath = [
     python3Packages.dnspython
     python3Packages.markdown
+    python3Packages.cryptography
     tdb
   ];
 
