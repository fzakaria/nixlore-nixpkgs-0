From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] cope: enable structuredAttrs
Date: Mon, 26 Oct 2026 11:58:44 +0000
Message-ID: <579193.patch.68291de4204b@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/68291de4204bddaba34a6e1a3310e817447218be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cope/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index ccdcf8f3a3c4..97681bcd84a5 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -71,6 +71,8 @@ perlPackages.buildPerlPackage {
       cp -f $src/new-cope $out/libexec/cope
     '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Colourful wrapper for terminal programs";
     homepage = "https://github.com/deftdawg/cope";
