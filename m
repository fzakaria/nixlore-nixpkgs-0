From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] gnucap: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:20 +0000
Message-ID: <498095.patch.d833fec8f44e@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/d833fec8f44eef65f48abff3e79051fea5cd8a90
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
index 056aac1fb914..41c4323f1e99 100644
--- a/pkgs/by-name/gn/gnucap/package.nix
+++ b/pkgs/by-name/gn/gnucap/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
         '';
       in
       stdenv.mkDerivation {
-        pname = "${finalAttrs.pname}-with-plugins";
+        pname = "gnucap-with-plugins";
         inherit (finalAttrs) version;
 
         propagatedBuildInputs = selectedPlugins;
