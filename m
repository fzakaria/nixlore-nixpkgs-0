From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bc: enable structuredAttrs
Date: Tue, 24 Nov 2026 11:47:48 +0000
Message-ID: <592537.patch.e19c6d6734a9@nixpkgs.nixlore.dev>
In-Reply-To: <592537@nixpkgs.nixlore.dev>
References: <592537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592537/commits/e19c6d6734a97157550e7aed7dc16a65eb2ca2ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bc/bc/package.nix b/pkgs/by-name/bc/bc/package.nix
index 92a8cce48f63..83e856852093 100644
--- a/pkgs/by-name/bc/bc/package.nix
+++ b/pkgs/by-name/bc/bc/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   # masss-rebuild.
   strictDeps = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GNU software calculator";
     homepage = "https://www.gnu.org/software/bc/";
