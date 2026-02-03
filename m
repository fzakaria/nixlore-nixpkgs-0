From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ronin: set pname
Date: Tue, 03 Feb 2026 22:21:12 +0000
Message-ID: <486713.patch.5e3d85f65e16@nixpkgs.nixlore.dev>
In-Reply-To: <486713@nixpkgs.nixlore.dev>
References: <486713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486713/commits/5e3d85f65e167d037c96b924d2dc9f7be845178c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ronin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/ronin/package.nix b/pkgs/by-name/ro/ronin/package.nix
index e19c0ac95b84..592e68a36cad 100644
--- a/pkgs/by-name/ro/ronin/package.nix
+++ b/pkgs/by-name/ro/ronin/package.nix
@@ -9,7 +9,7 @@
 }:
 
 bundlerEnv rec {
-  name = "ronin";
+  pname = "ronin";
   version = "2.1.1";
   gemdir = ./.;
 
