From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] corefonts: set strictDeps
Date: Mon, 22 Jun 2026 19:34:54 +0000
Message-ID: <534354.patch.a797b22169c0@nixpkgs.nixlore.dev>
In-Reply-To: <534354@nixpkgs.nixlore.dev>
References: <534354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534354/commits/a797b22169c0d41d65c4eb8baa45789c2cef7b69
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corefonts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/corefonts/package.nix b/pkgs/by-name/co/corefonts/package.nix
index 2e7d65b6c42b..daefc0bf66a9 100644
--- a/pkgs/by-name/co/corefonts/package.nix
+++ b/pkgs/by-name/co/corefonts/package.nix
@@ -146,6 +146,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   meta = {
     homepage = "https://corefonts.sourceforge.net/";
