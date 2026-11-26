From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gss: enable structuredAttrs
Date: Thu, 26 Nov 2026 09:51:07 +0000
Message-ID: <593524.patch.60f380d6874c@nixpkgs.nixlore.dev>
In-Reply-To: <593524@nixpkgs.nixlore.dev>
References: <593524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593524/commits/60f380d6874c846194a920758023544a8d52329f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gss/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gs/gss/package.nix b/pkgs/by-name/gs/gss/package.nix
index 679508da5888..9f15e9a22ab7 100644
--- a/pkgs/by-name/gs/gss/package.nix
+++ b/pkgs/by-name/gs/gss/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's,\(-lshishi\),-L${shishi}/lib \1,' $out/lib/libgss.la
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/gss/";
     description = "Generic Security Service";
