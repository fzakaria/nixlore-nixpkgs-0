From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: remove myself from maintainers
Date: Sun, 16 Aug 2026 20:41:20 +0000
Message-ID: <553431.patch.f7dc1d0334e5@nixpkgs.nixlore.dev>
In-Reply-To: <553431@nixpkgs.nixlore.dev>
References: <553431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553431/commits/f7dc1d0334e51b9a137ef0f42b58a12121e93a00
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been actively maintaining this for a while.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/sp/spotify/linux.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index c58552b91027..14fd578d31a7 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -249,7 +249,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = meta // {
     maintainers = with lib.maintainers; [
-      timokau
       ma27
     ];
   };
