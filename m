From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsa-udev-rules: install legacy oryx rules
Date: Mon, 28 Sep 2026 17:01:52 +0000
Message-ID: <567944.patch.f5c43b0a55b1@nixpkgs.nixlore.dev>
In-Reply-To: <567944@nixpkgs.nixlore.dev>
References: <567944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567944/commits/f5c43b0a55b155bf86f31643d3b271e2260cc17e
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsa-udev-rules/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zs/zsa-udev-rules/package.nix b/pkgs/by-name/zs/zsa-udev-rules/package.nix
index 45a1d7b88799..9928aac3ab0c 100644
--- a/pkgs/by-name/zs/zsa-udev-rules/package.nix
+++ b/pkgs/by-name/zs/zsa-udev-rules/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/lib/udev/rules.d
     cp dist/linux64/50-oryx.rules $out/lib/udev/rules.d/
+    cp dist/linux64/50-oryx-legacy.rules $out/lib/udev/rules.d/
     cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
   '';
 
