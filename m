From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmad: enable structuredAttrs
Date: Mon, 07 Sep 2026 22:50:13 +0000
Message-ID: <561069.patch.437e4699e0c4@nixpkgs.nixlore.dev>
In-Reply-To: <561069@nixpkgs.nixlore.dev>
References: <561069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561069/commits/437e4699e0c4f437e9897c8c9902778ef534407d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmad/package.nix b/pkgs/by-name/li/libmad/package.nix
index 5daac1a367f8..e2054f281db0 100644
--- a/pkgs/by-name/li/libmad/package.nix
+++ b/pkgs/by-name/li/libmad/package.nix
@@ -85,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
     ocaml-mad = ocamlPackages.mad;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://sourceforge.net/projects/mad/";
     description = "High-quality, fixed-point MPEG audio decoder supporting MPEG-1 and MPEG-2";
