From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] re2c: enable structuredAttrs
Date: Mon, 10 Aug 2026 12:10:59 +0000
Message-ID: <551108.patch.19a436740e82@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/19a436740e828b19f94e30cff8013617b83f77aa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re2c/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/re2c/package.nix b/pkgs/by-name/re/re2c/package.nix
index dc6c1754a855..e86740e4cb71 100644
--- a/pkgs/by-name/re/re2c/package.nix
+++ b/pkgs/by-name/re/re2c/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tool for writing very fast and very flexible scanners";
     homepage = "https://re2c.org";
