From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratatouille-lv2: 0.9.11 -> 0.9.12
Date: Sun, 15 Nov 2026 08:40:17 +0000
Message-ID: <588517.patch.140680e220cc@nixpkgs.nixlore.dev>
In-Reply-To: <588517@nixpkgs.nixlore.dev>
References: <588517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588517/commits/140680e220cc214495dd2dc137a54bb6d7af3f7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratatouille-lv2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/ratatouille-lv2/package.nix b/pkgs/by-name/ra/ratatouille-lv2/package.nix
index 047873441ded..1e8904492b01 100644
--- a/pkgs/by-name/ra/ratatouille-lv2/package.nix
+++ b/pkgs/by-name/ra/ratatouille-lv2/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ratatouille-lv2";
-  version = "0.9.11";
+  version = "0.9.12";
 
   src = fetchFromGitHub {
     owner = "brummer10";
     repo = "Ratatouille.lv2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mig3yUGSNz1xuyz6ljKqJUjNqmEcsbXSH1vTxTGdOFk=";
+    hash = "sha256-Emxpdc9Hx1rKgn3sGjS926/EWlhidOqCzZ3gS/RCKxU=";
     fetchSubmodules = true;
   };
 
