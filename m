From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neohtop: set `__structuredAttrs`
Date: Sun, 07 Jun 2026 22:59:22 +0000
Message-ID: <529305.patch.d7db87a6336b@nixpkgs.nixlore.dev>
In-Reply-To: <529305@nixpkgs.nixlore.dev>
References: <529305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529305/commits/d7db87a6336b8127564ac408b8fb51a7b9c05c5f
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neohtop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
index 67a99bc8052c..8cafeff1c63c 100644
--- a/pkgs/by-name/ne/neohtop/package.nix
+++ b/pkgs/by-name/ne/neohtop/package.nix
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neohtop";
   version = "1.2.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Abdenasser";
     repo = "neohtop";
