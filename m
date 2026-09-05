From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] check: enable structuredAttrs
Date: Sat, 05 Sep 2026 11:06:28 +0000
Message-ID: <560163.patch.4ab04c6e7a29@nixpkgs.nixlore.dev>
In-Reply-To: <560163@nixpkgs.nixlore.dev>
References: <560163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560163/commits/4ab04c6e7a2978950899d527dab2e1ff160b227f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/check/package.nix b/pkgs/by-name/ch/check/package.nix
index 5527d18144b6..08252374e864 100644
--- a/pkgs/by-name/ch/check/package.nix
+++ b/pkgs/by-name/ch/check/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Test can randomly fail: https://hydra.nixos.org/build/7243912
   doCheck = false;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Unit testing framework for C";
 
