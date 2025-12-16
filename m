From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pam_pgsql: add moraxyc as maintainer
Date: Tue, 16 Dec 2025 23:54:13 +0000
Message-ID: <471493.patch.265aad630096@nixpkgs.nixlore.dev>
In-Reply-To: <471493@nixpkgs.nixlore.dev>
References: <471493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471493/commits/265aad6300965e145cb37b28529d96396e281fdf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c662ab15436f6b421fe452ebea25b54e7f964fb)
---
 pkgs/by-name/pa/pam_pgsql/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
index 363006803243..f03fa69149ca 100644
--- a/pkgs/by-name/pa/pam_pgsql/package.nix
+++ b/pkgs/by-name/pa/pam_pgsql/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/pam-pgsql/pam-pgsql";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ moraxyc ];
   };
 }
