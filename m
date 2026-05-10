From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] cosmic-icons: enable __structuredAttrs
Date: Sun, 10 May 2026 06:38:10 +0000
Message-ID: <518601.patch.3c97da0cdb8d@nixpkgs.nixlore.dev>
In-Reply-To: <518601@nixpkgs.nixlore.dev>
References: <518601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518601/commits/3c97da0cdb8d606555b6e9afb39bfdeb92477e4b
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-icons/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 0bc5a0168044..3e96fefb273d 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -19,6 +19,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-3owl4M4vRyzjR4v74clyAxpNDu77rieSpYAVYfADHzY=";
   };
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ just ];
 
   justFlags = [
