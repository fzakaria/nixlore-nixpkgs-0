From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clevis: set meta.mainProgram
Date: Sat, 07 Feb 2026 20:15:37 +0000
Message-ID: <488079.patch.aec818ac0032@nixpkgs.nixlore.dev>
In-Reply-To: <488079@nixpkgs.nixlore.dev>
References: <488079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488079/commits/aec818ac0032b45384eb68c11d3a970be649a85f
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index a71ac5485cf5..5bb66c74b6c5 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -126,5 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/latchset/clevis/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
+    mainProgram = "clevis";
   };
 })
