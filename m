From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mblock-mlink: use archive.org source
Date: Sun, 06 Sep 2026 18:14:34 +0000
Message-ID: <560628.patch.d3def1475fe6@nixpkgs.nixlore.dev>
In-Reply-To: <560628@nixpkgs.nixlore.dev>
References: <560628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560628/commits/d3def1475fe6e48c9781a5116144d488cec41a8b
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mblock-mlink/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mb/mblock-mlink/package.nix b/pkgs/by-name/mb/mblock-mlink/package.nix
index e61adf30bdba..7f02886029a7 100644
--- a/pkgs/by-name/mb/mblock-mlink/package.nix
+++ b/pkgs/by-name/mb/mblock-mlink/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "1.2.0";
 
   src = fetchurl {
-    url = "https://dl.makeblock.com/mblock5/linux/mLink-${version}-amd64.deb";
+    url = "https://archive.org/download/mLink-${version}-amd64/mLink-${version}-amd64.deb";
     sha256 = "sha256-KLxj81ZjbEvhhaz0seNB4WXX5ybeZ7/WcT1dGfdWle0=";
   };
 
