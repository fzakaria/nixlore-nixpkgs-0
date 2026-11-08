From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cf: add philiptaron as maintainer
Date: Sun, 08 Nov 2026 03:18:31 +0000
Message-ID: <584816.patch.1887a03aa836@nixpkgs.nixlore.dev>
In-Reply-To: <584816@nixpkgs.nixlore.dev>
References: <584816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584816/commits/1887a03aa83605cd6aa38bcce5abe09e1da2ecc4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 23d710d40b55..eabf0b90dc4c 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -138,7 +138,10 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = with lib.maintainers; [ connornelson ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      philiptaron
+    ];
     mainProgram = "cf";
     # The CLI is built from source; npm supplies native binaries and WASM.
     sourceProvenance = with lib.sourceTypes; [
