From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/52] xacrodoc: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:57 +0000
Message-ID: <564645.patch.42f50eda2aa0@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/42f50eda2aa0481d166f761750f01b81006aa11b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xacrodoc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xa/xacrodoc/package.nix b/pkgs/by-name/xa/xacrodoc/package.nix
index c4b8491e599e..298752ec52c9 100644
--- a/pkgs/by-name/xa/xacrodoc/package.nix
+++ b/pkgs/by-name/xa/xacrodoc/package.nix
@@ -41,7 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "xacrodoc"
   ];
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
