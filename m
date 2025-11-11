From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: remove jshcmpbll as maintainer
Date: Tue, 11 Nov 2025 23:35:19 +0000
Message-ID: <460802.patch.0c1d03365b94@nixpkgs.nixlore.dev>
In-Reply-To: <460802@nixpkgs.nixlore.dev>
References: <460802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460802/commits/0c1d03365b9424a4d03d9af81861c869dd98ebf5
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not have time to be a maintainer
---
 pkgs/by-name/da/davinci-resolve/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 2742fbc51974..e1f8fc39a5d2 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -304,7 +304,6 @@ buildFHSEnv {
     license = licenses.unfree;
     maintainers = with maintainers; [
       amarshall
-      jshcmpbll
       orivej
       XBagon
     ];
