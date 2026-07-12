From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picocom: add myself as maintainer
Date: Sun, 12 Jul 2026 21:09:23 +0000
Message-ID: <541200.patch.e23b6da0a78a@nixpkgs.nixlore.dev>
In-Reply-To: <541200@nixpkgs.nixlore.dev>
References: <541200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541200/commits/e23b6da0a78a3285450bdefc9faf888efe777cd1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe257763bd4fa5fadbdbc9d1bd3ca4a304a95b0d)
---
 pkgs/by-name/pi/picocom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/picocom/package.nix b/pkgs/by-name/pi/picocom/package.nix
index bca2dbd1f25d..38766e468d92 100644
--- a/pkgs/by-name/pi/picocom/package.nix
+++ b/pkgs/by-name/pi/picocom/package.nix
@@ -61,5 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     mainProgram = "picocom";
+    maintainers = [ lib.maintainers.ninelore ];
   };
 })
