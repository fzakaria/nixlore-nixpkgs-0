From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onetbb: enable structuredAttrs
Date: Tue, 24 Nov 2026 12:43:28 +0000
Message-ID: <592553.patch.650c3818059c@nixpkgs.nixlore.dev>
In-Reply-To: <592553@nixpkgs.nixlore.dev>
References: <592553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592553/commits/650c3818059cf0058d0ad0baffb729b02a60bc1b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onetbb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index d1750c513648..1024d1f5805e 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -104,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
     HWLOC_SYNTHETIC = "node:1 core:1 pu:1";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "oneAPI Threading Building Blocks";
     homepage = "https://uxlfoundation.github.io/oneTBB/";
