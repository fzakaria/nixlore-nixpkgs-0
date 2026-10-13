From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icinga2: add al2klimov to maintainers
Date: Tue, 13 Oct 2026 09:52:46 +0000
Message-ID: <573548.patch.f293958dfc2b@nixpkgs.nixlore.dev>
In-Reply-To: <573548@nixpkgs.nixlore.dev>
References: <573548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573548/commits/f293958dfc2b90d4943c7337a68927b67ec2a488
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icinga2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index 812ba81ee48c..9d2961cd0460 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -143,6 +143,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.icinga.com";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ helsinki-Jo ];
+    maintainers = with lib.maintainers; [
+      helsinki-Jo
+      al2klimov
+    ];
   };
 })
