From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cope: enable structuredAttrs
Date: Thu, 22 Oct 2026 21:47:04 +0000
Message-ID: <577542.patch.221155cda0e5@nixpkgs.nixlore.dev>
In-Reply-To: <577542@nixpkgs.nixlore.dev>
References: <577542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577542/commits/221155cda0e510d03e98fa6a8c06d7e6bb751a92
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
