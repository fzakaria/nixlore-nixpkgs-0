From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bogofilter: add Stebalien as maintainer
Date: Mon, 02 Mar 2026 16:32:40 +0000
Message-ID: <495882.patch.cd3a1b76a0f7@nixpkgs.nixlore.dev>
In-Reply-To: <495882@nixpkgs.nixlore.dev>
References: <495882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495882/commits/cd3a1b76a0f7bd5cd1f0e84232d7d6612ef8ad25
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bogofilter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
index eb079a8625a1..9921e12c0262 100644
--- a/pkgs/by-name/bo/bogofilter/package.nix
+++ b/pkgs/by-name/bo/bogofilter/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "bogofilter";
+    maintainers = with lib.maintainers; [ Stebalien ];
     platforms = lib.platforms.linux;
   };
 })
