From: "1000101" <b1000101@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: remove myself as maintainer
Date: Sun, 11 Jan 2026 09:49:38 +0000
Message-ID: <478970.patch.8043cfcc2803@nixpkgs.nixlore.dev>
In-Reply-To: <478970@nixpkgs.nixlore.dev>
References: <478970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478970/commits/8043cfcc2803cbcd8c2b65aeb691638bb8dfca56
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparrow/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index c31e9efeed4f..f8cc2525c3ff 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -302,7 +302,6 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       msgilligan
-      _1000101
     ];
     platforms = [
       "x86_64-linux"
