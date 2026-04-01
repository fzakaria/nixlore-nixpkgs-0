From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibm-plex: add maintainer magicquark
Date: Wed, 01 Apr 2026 04:57:58 +0000
Message-ID: <505549.patch.8f923979aa87@nixpkgs.nixlore.dev>
In-Reply-To: <505549@nixpkgs.nixlore.dev>
References: <505549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505549/commits/8f923979aa877a7551785ddff9f2cf26ac071291
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-plex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 76ffd58461b0..b87f6cabff55 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -52,6 +52,7 @@ let
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
+      magicquark
       ners
       romildo
       ryanccn
