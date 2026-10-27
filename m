From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libavif: enable structuredAttrs
Date: Tue, 27 Oct 2026 12:50:23 +0000
Message-ID: <579644.patch.8af8777b2a77@nixpkgs.nixlore.dev>
In-Reply-To: <579644@nixpkgs.nixlore.dev>
References: <579644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579644/commits/8af8777b2a77c79ed64ace6905c6dfdf51877210
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 446594915076..10cd1a4ef618 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -112,6 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "_IMPORT_PREFIX \"$out\"" "_IMPORT_PREFIX \"$dev\""
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C implementation of the AV1 Image File Format";
     longDescription = ''
