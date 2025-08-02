From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flex-ncat: provide changelog
Date: Sat, 02 Aug 2025 11:46:51 +0000
Message-ID: <430349.patch.08a6e6d44435@nixpkgs.nixlore.dev>
In-Reply-To: <430349@nixpkgs.nixlore.dev>
References: <430349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430349/commits/08a6e6d44435643a755b9a2d26cbdc3300ddb671
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flex-ncat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flex-ncat/package.nix b/pkgs/by-name/fl/flex-ncat/package.nix
index ef1db211d8ea..9d0ac31c9e65 100644
--- a/pkgs/by-name/fl/flex-ncat/package.nix
+++ b/pkgs/by-name/fl/flex-ncat/package.nix
@@ -23,6 +23,7 @@ buildGoModule rec {
   meta = {
     homepage = "https://github.com/kc2g-flex-tools/nCAT";
     description = "FlexRadio remote control (CAT) via hamlib/rigctl protocol";
+    changelog = "https://github.com/kc2g-flex-tools/nCAT/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mvs ];
     mainProgram = "nCAT";
