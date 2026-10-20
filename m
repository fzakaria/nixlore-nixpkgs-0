From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llhttp: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:50:21 +0000
Message-ID: <576367.patch.00e0b36308b6@nixpkgs.nixlore.dev>
In-Reply-To: <576367@nixpkgs.nixlore.dev>
References: <576367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576367/commits/00e0b36308b6c461e63923698c5e532595e87117
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llhttp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
index 1da0e98891c7..d4d5c392e5c4 100644
--- a/pkgs/by-name/ll/llhttp/package.nix
+++ b/pkgs/by-name/ll/llhttp/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Port of http_parser to llparse";
     homepage = "https://llhttp.org/";
