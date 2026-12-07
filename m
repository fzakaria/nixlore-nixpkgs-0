From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpd-notification: add fazzi as maintainer
Date: Mon, 07 Dec 2026 13:59:35 +0000
Message-ID: <598773.patch.d56906ca46c9@nixpkgs.nixlore.dev>
In-Reply-To: <598773@nixpkgs.nixlore.dev>
References: <598773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598773/commits/d56906ca46c9781dfd76bac1c7aab3a3595b7977
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
