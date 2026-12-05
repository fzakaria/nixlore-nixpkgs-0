From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: enable structuredAttrs
Date: Sat, 05 Dec 2026 15:52:31 +0000
Message-ID: <597986.patch.33a32e9bdf72@nixpkgs.nixlore.dev>
In-Reply-To: <597986@nixpkgs.nixlore.dev>
References: <597986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597986/commits/33a32e9bdf7266b37e74e4e9d19052edacbe9f66
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 7fa226c21f77..342859710356 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.greenwoodsoftware.com/less/";
     description = "More advanced file pager than 'more'";
