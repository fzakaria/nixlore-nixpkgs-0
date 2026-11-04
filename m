From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fan2go: enable structuredAttrs
Date: Wed, 04 Nov 2026 12:03:33 +0000
Message-ID: <583167.patch.143a1dd81e44@nixpkgs.nixlore.dev>
In-Reply-To: <583167@nixpkgs.nixlore.dev>
References: <583167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583167/commits/143a1dd81e443d08d367870bd2766735477c061b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fan2go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fan2go/package.nix b/pkgs/by-name/fa/fan2go/package.nix
index 1559695d5646..6a6f5ad2ba1d 100644
--- a/pkgs/by-name/fa/fan2go/package.nix
+++ b/pkgs/by-name/fa/fan2go/package.nix
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "fan2go";
   version = "0.15.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "markusressel";
     repo = "fan2go";
