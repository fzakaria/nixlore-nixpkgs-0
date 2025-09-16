From: "Anton Curanz" <anton@curanz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] iterm2: 3.5.14 -> 3.6.0
Date: Tue, 16 Sep 2025 16:53:48 +0000
Message-ID: <443504.patch.5f536e9b9249@nixpkgs.nixlore.dev>
In-Reply-To: <443504@nixpkgs.nixlore.dev>
References: <443504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443504/commits/5f536e9b924987470e1d52dabb463cd1a7e43874
X-GitHub-Login: antoncuranz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index b441940fb430..74a2f4599b00 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.5.14";
+  version = "3.6.0";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-cF7gg4kT0z/7Qu7d6AyXpnvrSQ937JbFUgpXw5F4AWE=";
+    hash = "sha256-RYBajRsC0Ao8j+/I0zF1eKa4R67EKBI8AXvbna1ncuU=";
   };
 
   dontFixup = true;
