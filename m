From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittype: 0.10.2 -> 0.10.3
Date: Sat, 10 Oct 2026 07:46:38 +0000
Message-ID: <572377.patch.5ea812b44e70@nixpkgs.nixlore.dev>
In-Reply-To: <572377@nixpkgs.nixlore.dev>
References: <572377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572377/commits/5ea812b44e70857c10f1849352c134cd75ba6446
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gittype/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gittype/package.nix b/pkgs/by-name/gi/gittype/package.nix
index 5176da4d0894..432d7411e62e 100644
--- a/pkgs/by-name/gi/gittype/package.nix
+++ b/pkgs/by-name/gi/gittype/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gittype";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "unhappychoice";
     repo = "gittype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-343lPlLrfHHZEfhFEZGAXwzxGg1I2YpGQERcFU2bJZY=";
+    hash = "sha256-Ijlj0DSg12nvlvT76czR3xMvUgVpkXJWlVM4gEeWScI=";
   };
 
-  cargoHash = "sha256-tca8fV7KWd/Ab0+J3eymhjXZfGUsF6LXhgP4HKYisq4=";
+  cargoHash = "sha256-C3idJ/7wdX838fqhARWBrMNHlPKf53bM4661kGxh9XE=";
 
   nativeBuildInputs = [ pkg-config ];
 
