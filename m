From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxkbcommon: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:11:13 +0000
Message-ID: <590942.patch.2a7cf5df4e12@nixpkgs.nixlore.dev>
In-Reply-To: <590942@nixpkgs.nixlore.dev>
References: <590942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590942/commits/2a7cf5df4e122d46d7668d05ae2ca688a4b89043
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxkbcommon_8/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index e8fbcb000953..a65383b7aa5c 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library to handle keyboard descriptions";
     longDescription = ''
