From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sssd: add liberodark to maintainers
Date: Tue, 16 Sep 2025 08:23:48 +0000
Message-ID: <443366.patch.d693a26c9a77@nixpkgs.nixlore.dev>
In-Reply-To: <443366@nixpkgs.nixlore.dev>
References: <443366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443366/commits/d693a26c9a77856080b033ae69476a3e6e5fc19a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sssd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index 1beb867fe91d..04118ecc168f 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -221,7 +221,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://sssd.io/release-notes/sssd-${finalAttrs.version}.html";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ illustris ];
+    maintainers = with lib.maintainers; [
+      illustris
+      liberodark
+    ];
     pkgConfigModules = [
       "ipa_hbac"
       "sss_certmap"
