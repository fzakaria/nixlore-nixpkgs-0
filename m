From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromaprint: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:40:15 +0000
Message-ID: <575039.patch.d8a9a4893f43@nixpkgs.nixlore.dev>
In-Reply-To: <575039@nixpkgs.nixlore.dev>
References: <575039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575039/commits/d8a9a4893f43d2cfe36a055f33c1dd61466e3a7a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 9ffaf7bc9aec..8e21d70ce3cc 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postCheck
     '';
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/acoustid/chromaprint/releases/tag/v${finalAttrs.version}";
     homepage = "https://acoustid.org/chromaprint";
