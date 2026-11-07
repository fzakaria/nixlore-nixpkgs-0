From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/90] libopenmpt: enable structuredAttrs
Date: Sat, 07 Nov 2026 22:41:51 +0000
Message-ID: <584726.patch.43fa068ad6a8@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/43fa068ad6a820d9f3eaa52db29eb5ca0c702e8b
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenmpt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 57ab45860a12..e62f9e49d938 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Cross-platform C++ and C library to decode tracked music files into a raw PCM audio stream";
     mainProgram = "openmpt123";
