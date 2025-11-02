From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-git-prompt: fix hash
Date: Sun, 02 Nov 2025 19:03:35 +0000
Message-ID: <457880.patch.7fc0d0fe049b@nixpkgs.nixlore.dev>
In-Reply-To: <457880@nixpkgs.nixlore.dev>
References: <457880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457880/commits/7fc0d0fe049bd43ed13f50aca883f414946a8a86
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-git-prompt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bash-git-prompt/package.nix b/pkgs/by-name/ba/bash-git-prompt/package.nix
index 9bcee20b24b3..2f943a887c38 100644
--- a/pkgs/by-name/ba/bash-git-prompt/package.nix
+++ b/pkgs/by-name/ba/bash-git-prompt/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "magicmonty";
     repo = "bash-git-prompt";
     rev = "e733ada3e93fd9fdb6e9d1890e38e6e523522da7";
-    hash = "sha256-FWeYzISY4+cS2xg6skfcpTXgbkBs41E/EzEb3JNdFoQ=";
+    hash = "sha256-6uUoYSjpGJGOgnLiIR0SdmLZKPG4GNB+e2Y9HpJUODQ=";
   };
 
   buildInputs = [ python3 ];
