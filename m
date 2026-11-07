From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itstool: enable structuredAttrs
Date: Sat, 07 Nov 2026 23:57:32 +0000
Message-ID: <584752.patch.9b372a9222de@nixpkgs.nixlore.dev>
In-Reply-To: <584752@nixpkgs.nixlore.dev>
References: <584752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584752/commits/9b372a9222de2a1d60f0b7a10969315791b3235b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itstool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
index 1244e0cb1728..9eb1817a97b4 100644
--- a/pkgs/by-name/it/itstool/package.nix
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://itstool.org/";
     description = "XML to PO and back again";
