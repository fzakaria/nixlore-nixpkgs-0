From: "Anton Curanz" <anton@curanz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iterm2: 3.5.14 -> 3.6.0
Date: Tue, 16 Sep 2025 16:50:12 +0000
Message-ID: <443502.patch.c81b142d9b7b@nixpkgs.nixlore.dev>
In-Reply-To: <443502@nixpkgs.nixlore.dev>
References: <443502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443502/commits/c81b142d9b7b839620da732d57f894d677f8c7b7
X-GitHub-Login: antoncuranz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 199911c7efc4..74a2f4599b00 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation rec {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "";
+    hash = "sha256-RYBajRsC0Ao8j+/I0zF1eKa4R67EKBI8AXvbna1ncuU=";
   };
 
   dontFixup = true;
