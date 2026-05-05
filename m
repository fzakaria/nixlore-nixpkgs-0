From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace: set license
Date: Tue, 05 May 2026 19:13:15 +0000
Message-ID: <516986.patch.748036a3df1a@nixpkgs.nixlore.dev>
In-Reply-To: <516986@nixpkgs.nixlore.dev>
References: <516986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516986/commits/748036a3df1a94f5f97dd15b6af0dcae24f126d6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason: could not find a license in the source code
---
 pkgs/by-name/re/replace/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index 0030d562f921..1d8550f4870f 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://replace.richardlloyd.org.uk/";
     mainProgram = "replace-literal";
     platforms = lib.platforms.unix;
+    license = lib.licenses.unfree;
   };
 })
