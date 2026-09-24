From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskflow: Add @shymega to maintainers list
Date: Thu, 24 Sep 2026 14:56:12 +0000
Message-ID: <566537.patch.c23b6d8f1b0e@nixpkgs.nixlore.dev>
In-Reply-To: <566537@nixpkgs.nixlore.dev>
References: <566537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566537/commits/c23b6d8f1b0e3bfec7ccd66551386237cba3507f
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskflow/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index dec4016133dd..90555c4172f7 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -121,7 +121,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/deskflow/deskflow";
     description = "Share one mouse and keyboard between multiple computers on Windows, macOS and Linux";
     mainProgram = "deskflow";
-    maintainers = with lib.maintainers; [ flacks ];
+    maintainers = with lib.maintainers; [
+      flacks
+      shymega
+    ];
     license = with lib.licenses; [
       gpl2Plus
       openssl
