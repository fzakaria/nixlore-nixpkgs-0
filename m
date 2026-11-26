From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] snappy: enable structuredAttrs
Date: Thu, 26 Nov 2026 14:41:55 +0000
Message-ID: <593666.patch.1702efd55447@nixpkgs.nixlore.dev>
In-Reply-To: <593666@nixpkgs.nixlore.dev>
References: <593666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593666/commits/1702efd5544742ca7dc0e8e021a5b0cbc3fc7a54
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
index a8e5d97a3ee8..41f4dc470619 100644
--- a/pkgs/by-name/sn/snappy/package.nix
+++ b/pkgs/by-name/sn/snappy/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
   # requires gbenchmark and gtest but it also installs them out $dev
   doCheck = false;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://google.github.io/snappy/";
     license = lib.licenses.bsd3;
