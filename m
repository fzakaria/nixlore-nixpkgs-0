From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libressl: add ruuda as maintainer
Date: Fri, 01 May 2026 20:19:48 +0000
Message-ID: <515600.patch.16656233905a@nixpkgs.nixlore.dev>
In-Reply-To: <515600@nixpkgs.nixlore.dev>
References: <515600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515600/commits/16656233905ab0ff2fa329c86593cb925094b1e7
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been keeping this package up to date over the past few years, since
I run a webserver that depends on it. I'd be happy to be co-maintainer
for it, and hopefully reduce the load on others.
---
 pkgs/by-name/li/libressl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 8d6f40f61c01..fba1c17d5180 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -96,6 +96,7 @@ let
         maintainers = with lib.maintainers; [
           thoughtpolice
           fpletz
+          ruuda
         ];
         inherit knownVulnerabilities;
 
