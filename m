From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2n: enable auto-update
Date: Sat, 24 Oct 2026 21:06:53 +0000
Message-ID: <578500.patch.695868495857@nixpkgs.nixlore.dev>
In-Reply-To: <578500@nixpkgs.nixlore.dev>
References: <578500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578500/commits/6958684958573f974e1a5bee9271d1e64b79585a
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2n/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/n2/n2n/package.nix b/pkgs/by-name/n2/n2n/package.nix
index 0422c2b39c4c..63b4d1b5b574 100644
--- a/pkgs/by-name/n2/n2n/package.nix
+++ b/pkgs/by-name/n2/n2n/package.nix
@@ -10,7 +10,6 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "n2n";
   version = "3.1.1";
-  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "ntop";
