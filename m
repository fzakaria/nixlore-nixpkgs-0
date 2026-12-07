From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-summon-provider: 1.17.5 -> 1.17.6
Date: Mon, 07 Dec 2026 03:43:37 +0000
Message-ID: <598583.patch.87039790ecb9@nixpkgs.nixlore.dev>
In-Reply-To: <598583@nixpkgs.nixlore.dev>
References: <598583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598583/commits/87039790ecb9fab1092b7c83afc86ed354f4f3ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-summon-provider/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
index 9a313d49d4bb..8acf3ca56293 100644
--- a/pkgs/by-name/go/gopass-summon-provider/package.nix
+++ b/pkgs/by-name/go/gopass-summon-provider/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-summon-provider";
-  version = "1.17.5";
+  version = "1.17.6";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-summon-provider";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bpbZFeQEDhqdiysl2vslv5gk5HHoiBkPIhktMA9yg5c=";
+    hash = "sha256-t8XZWPp8L9WaocXuQHwZXThcUzgad48qQWN0f7sR9Mk=";
   };
 
-  vendorHash = "sha256-7/tHK79FhJaIiIlQ7hdXb5nSXNrYK1IPjfUBfqSlzmw=";
+  vendorHash = "sha256-4HVY/AozAujBP15VQq5D3cz9jKuRmW3bgpLTpHQW3To=";
 
   subPackages = [ "." ];
 
