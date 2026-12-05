From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planify: 4.21.1 -> 4.21.2
Date: Sat, 05 Dec 2026 23:00:58 +0000
Message-ID: <598127.patch.054a462e893e@nixpkgs.nixlore.dev>
In-Reply-To: <598127@nixpkgs.nixlore.dev>
References: <598127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598127/commits/054a462e893e32d08175809c2e88a2861941cb3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 7f19dee280b2..5dc3280ec339 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "planify";
-  version = "4.21.1";
+  version = "4.21.2";
 
   src = fetchFromGitHub {
     owner = "alainm23";
     repo = "planify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IxiPk2hqOK0v7/heXRe/DdlRxZFjsPckQyj0+Z590MI=";
+    hash = "sha256-2YNTodQHgSBbvrETESPBkWb7zoinHowz27eE8HjCkQE=";
     fetchSubmodules = true;
   };
 
