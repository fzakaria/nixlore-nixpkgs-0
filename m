From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-irssi: fix version scheme
Date: Mon, 20 Jul 2026 10:58:21 +0000
Message-ID: <543813.patch.070e9428d745@nixpkgs.nixlore.dev>
In-Reply-To: <543813@nixpkgs.nixlore.dev>
References: <543813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543813/commits/070e9428d7456112479d336545af5f18610f7948
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-irssi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish-irssi/package.nix b/pkgs/by-name/fi/fish-irssi/package.nix
index 6dcfb1bfc05a..7b15a7c33066 100644
--- a/pkgs/by-name/fi/fish-irssi/package.nix
+++ b/pkgs/by-name/fi/fish-irssi/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation {
   pname = "fish-irssi";
-  version = "unstable-2023-08-05";
+  version = "1.6-unstable-2023-08-05";
 
   src = fetchFromGitHub {
     owner = "falsovsky";
