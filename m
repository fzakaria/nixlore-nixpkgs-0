From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libiberty: enable __structuredAttrs
Date: Sun, 06 Sep 2026 16:25:35 +0000
Message-ID: <560597.patch.6e55015fc482@nixpkgs.nixlore.dev>
In-Reply-To: <560597@nixpkgs.nixlore.dev>
References: <560597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560597/commits/6e55015fc4823f4078128828cf0e5f1abbdd746d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiberty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libiberty/package.nix b/pkgs/by-name/li/libiberty/package.nix
index 6f0441861a89..3e1619adbd57 100644
--- a/pkgs/by-name/li/libiberty/package.nix
+++ b/pkgs/by-name/li/libiberty/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation {
     cp pic/libiberty.a $out/lib*/libiberty.a
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gcc.gnu.org/";
     license = lib.licenses.lgpl2;
