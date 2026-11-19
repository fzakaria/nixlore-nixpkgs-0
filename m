From: "Andres Zambrano" <andreszb@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: add andreszb to maintainers
Date: Thu, 19 Nov 2026 19:03:45 +0000
Message-ID: <590558.patch.2a8a52a593b0@nixpkgs.nixlore.dev>
In-Reply-To: <590558@nixpkgs.nixlore.dev>
References: <590558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590558/commits/2a8a52a593b061240d0b6b0211b5e9aa9e37139e
X-GitHub-Login: andreszb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ti/ticktick/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index 0479b3875e5f..c6c08f7997d8 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ticktick.com/home/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
+      andreszb
       hbjydev
       jonocodes
     ];
