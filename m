From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intltool: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:45:06 +0000
Message-ID: <577037.patch.76330b3cfb28@nixpkgs.nixlore.dev>
In-Reply-To: <577037@nixpkgs.nixlore.dev>
References: <577037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577037/commits/76330b3cfb28f74be9abf2db0e11b31fa405755f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intltool/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intltool/package.nix b/pkgs/by-name/in/intltool/package.nix
index 7576bde5445e..67d3468c4274 100644
--- a/pkgs/by-name/in/intltool/package.nix
+++ b/pkgs/by-name/in/intltool/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace $f --replace "${buildPackages.perl}" "${perlPackages.perl}"
     done
   '';
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Translation helper tool";
     homepage = "https://launchpad.net/intltool/";
