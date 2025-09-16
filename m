From: "Anton Curanz" <anton@curanz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] iterm2: 3.6.0 -> 3.6.4
Date: Tue, 16 Sep 2025 16:53:51 +0000
Message-ID: <443504.patch.2f3c011e5f09@nixpkgs.nixlore.dev>
In-Reply-To: <443504@nixpkgs.nixlore.dev>
References: <443504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443504/commits/2f3c011e5f09d1304095736b733ce4cc70623537
X-GitHub-Login: antoncuranz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 08b358430503..1b30fcf52b0a 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation rec {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "";
+    hash = "sha256-mqGXl6qEgK6b/hOW6r4I+p0/rit3a63CWMDFBoVoicI=";
   };
 
   dontFixup = true;
