From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] popt: enable structuredAttrs
Date: Tue, 24 Nov 2026 11:44:32 +0000
Message-ID: <592534.patch.f219dbccc080@nixpkgs.nixlore.dev>
In-Reply-To: <592534@nixpkgs.nixlore.dev>
References: <592534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592534/commits/f219dbccc0807ad6f76e3c0fdc807479c38e1534
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
index 6dfda2b81125..ab8fbecd5e14 100644
--- a/pkgs/by-name/po/popt/package.nix
+++ b/pkgs/by-name/po/popt/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # fails
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/rpm-software-management/popt";
     description = "Command line option parsing library";
