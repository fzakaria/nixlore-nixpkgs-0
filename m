From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-channelstatus: fix installation files
Date: Wed, 09 Dec 2026 12:17:36 +0000
Message-ID: <599800.patch.ba052a487f87@nixpkgs.nixlore.dev>
In-Reply-To: <599800@nixpkgs.nixlore.dev>
References: <599800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599800/commits/ba052a487f8762b7724246753339543b0234146c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-channelstatus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-channelstatus/package.nix b/pkgs/by-name/ni/nixos-channelstatus/package.nix
index 2eee1b5eef10..d1510547d600 100644
--- a/pkgs/by-name/ni/nixos-channelstatus/package.nix
+++ b/pkgs/by-name/ni/nixos-channelstatus/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sTZW9M76+NXcChIDFRygvmWz9El+A6+sIYpqRYOCB50=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/src";
+
   dontBuild = true;
 
   installPhase = ''
