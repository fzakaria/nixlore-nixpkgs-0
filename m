From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autocomplete: 25.03.19 -> 26.08.03
Date: Mon, 03 Aug 2026 18:34:37 +0000
Message-ID: <548892.patch.4a43fa3cbb91@nixpkgs.nixlore.dev>
In-Reply-To: <548892@nixpkgs.nixlore.dev>
References: <548892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548892/commits/4a43fa3cbb91d97612a586265c769ea6c3c63642
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-autocomplete/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-autocomplete/package.nix b/pkgs/by-name/zs/zsh-autocomplete/package.nix
index 36686ed86718..4f9559e74be8 100644
--- a/pkgs/by-name/zs/zsh-autocomplete/package.nix
+++ b/pkgs/by-name/zs/zsh-autocomplete/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "zsh-autocomplete";
-  version = "25.03.19";
+  version = "26.08.03";
 
   src = fetchFromGitHub {
     owner = "marlonrichert";
     repo = "zsh-autocomplete";
     rev = version;
-    sha256 = "sha256-eb5a5WMQi8arZRZDt4aX1IV+ik6Iee3OxNMCiMnjIx4=";
+    sha256 = "sha256-NZLlRJZobUj3W94mRG245lGqDb1hE9x0nC9tRx58+Js=";
   };
 
   strictDeps = true;
