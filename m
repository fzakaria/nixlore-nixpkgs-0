From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunner: 0.0.10 -> 0.0.12
Date: Fri, 25 Jul 2025 05:03:21 +0000
Message-ID: <428233.patch.142c615a720a@nixpkgs.nixlore.dev>
In-Reply-To: <428233@nixpkgs.nixlore.dev>
References: <428233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428233/commits/142c615a720a82e9f8936dd637469d8ca53364fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stunner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stunner/package.nix b/pkgs/by-name/st/stunner/package.nix
index e840f10848aa..a90475b2fa7e 100644
--- a/pkgs/by-name/st/stunner/package.nix
+++ b/pkgs/by-name/st/stunner/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.0.10";
+  version = "0.0.12";
 in
 buildGoModule {
   pname = "stunner";
@@ -15,7 +15,7 @@ buildGoModule {
     owner = "jaxxstorm";
     repo = "stunner";
     tag = "v${version}";
-    hash = "sha256-rwoid49YkrXU59XiC6zY6562MShomozQNV0KFPv7oMM=";
+    hash = "sha256-f45MliWauAkUkffcoexRz+ZjWUYmhZ6yVKqqdC56V04=";
   };
 
   vendorHash = "sha256-tO61UBZxPBg6oFKOuMjPSb4EHZ9wPAyBsdQZb7DLdw0=";
