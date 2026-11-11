From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission-remote-gtk: adopt
Date: Wed, 11 Nov 2026 13:11:04 +0000
Message-ID: <586710.patch.9aeec944f937@nixpkgs.nixlore.dev>
In-Reply-To: <586710@nixpkgs.nixlore.dev>
References: <586710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586710/commits/9aeec944f9372f50127193139bb4a1d81b2a18a8
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this was unmaintained, I don't mind stepping up.
---
 pkgs/by-name/tr/transmission-remote-gtk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/transmission-remote-gtk/package.nix b/pkgs/by-name/tr/transmission-remote-gtk/package.nix
index ca63ed2234dc..b1b0a30da2ac 100644
--- a/pkgs/by-name/tr/transmission-remote-gtk/package.nix
+++ b/pkgs/by-name/tr/transmission-remote-gtk/package.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/transmission-remote-gtk/transmission-remote-gtk/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ chvp ];
   };
 })
