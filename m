From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rauc: adopt
Date: Tue, 11 Nov 2025 07:10:48 +0000
Message-ID: <460589.patch.639d40eadd75@nixpkgs.nixlore.dev>
In-Reply-To: <460589@nixpkgs.nixlore.dev>
References: <460589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460589/commits/639d40eadd75189abe53130c6c7edf8c81643f33
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rauc/package.nix b/pkgs/by-name/ra/rauc/package.nix
index 3cb31bd45f72..38626a51ebba 100644
--- a/pkgs/by-name/ra/rauc/package.nix
+++ b/pkgs/by-name/ra/rauc/package.nix
@@ -67,7 +67,10 @@ stdenv.mkDerivation rec {
     description = "Safe and secure software updates for embedded Linux";
     homepage = "https://rauc.io";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ emantor ];
+    maintainers = with lib.maintainers; [
+      emantor
+      numinit
+    ];
     platforms = with lib.platforms; linux;
     mainProgram = "rauc";
   };
