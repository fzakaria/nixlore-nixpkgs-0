From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] libestr: use https for sources
Date: Wed, 04 Mar 2026 13:15:54 +0000
Message-ID: <496560.patch.df0ba20f2fa2@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/df0ba20f2fa2233eb12b30db594ad9b56f40fef7
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/li/libestr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libestr/package.nix b/pkgs/by-name/li/libestr/package.nix
index b6f29972b134..ef53dac775aa 100644
--- a/pkgs/by-name/li/libestr/package.nix
+++ b/pkgs/by-name/li/libestr/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.11";
 
   src = fetchurl {
-    url = "http://libestr.adiscon.com/files/download/libestr-${finalAttrs.version}.tar.gz";
+    url = "https://libestr.adiscon.com/files/download/libestr-${finalAttrs.version}.tar.gz";
     sha256 = "0910ifzcs8kpd3srrr4fvbacgh2zrc6yn7i4rwfj6jpzhlkjnqs6";
   };
 
