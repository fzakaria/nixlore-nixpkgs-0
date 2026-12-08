From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpd-notification: add fazzi as maintainer
Date: Tue, 08 Dec 2026 06:48:07 +0000
Message-ID: <599086.patch.7f0114ea8877@nixpkgs.nixlore.dev>
In-Reply-To: <599086@nixpkgs.nixlore.dev>
References: <599086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599086/commits/7f0114ea88777689add65156777a67a97644af85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d56906ca46c9781dfd76bac1c7aab3a3595b7977)
---
 pkgs/by-name/mp/mpd-notification/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 8c7d75b14c08..91fe9d4304b9 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       CaitlinDavitt
+      fazzi
       matthiasbeyer
     ];
     platforms = lib.platforms.unix;
