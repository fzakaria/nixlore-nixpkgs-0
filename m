From: "mikaeladev" <mikaeladev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpd-discord-rpc: 1.11.0 -> 1.12.0
Date: Thu, 10 Dec 2026 07:35:16 +0000
Message-ID: <600202.patch.62482c229ba8@nixpkgs.nixlore.dev>
In-Reply-To: <600202@nixpkgs.nixlore.dev>
References: <600202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600202/commits/62482c229ba8eee7f23c3dc1695bdeb143975480
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-discord-rpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-discord-rpc/package.nix b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
index f9050b70a785..71afe438ed5f 100644
--- a/pkgs/by-name/mp/mpd-discord-rpc/package.nix
+++ b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mpd-discord-rpc";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "JakeStanger";
     repo = "mpd-discord-rpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vP6d5HxlfLSIobWm7h34ttHjzpx+UZKE6Iyj9QfTRl0=";
+    hash = "sha256-/F5r+v7t2eKjWjjLjywJjD9ZquQgmtpRjBJ8EhHpg0s=";
   };
 
-  cargoHash = "sha256-Pw/Y3STSzOtgWYu1OnmdV2Ybxl1WuIwqfGKbmRruR7w=";
+  cargoHash = "sha256-Qq0G8EXwplimv7ofO62/Yu62JoV6NAqCXR7YQIS3Xw8=";
 
   nativeBuildInputs = [
     pkg-config
