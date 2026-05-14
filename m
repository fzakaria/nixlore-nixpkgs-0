From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit_gnome: allow xdg-autostart in non-GNOME environments
Date: Thu, 14 May 2026 09:39:36 +0000
Message-ID: <520057.patch.30767d91f4db@nixpkgs.nixlore.dev>
In-Reply-To: <520057@nixpkgs.nixlore.dev>
References: <520057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520057/commits/30767d91f4db88634b1b3bc39448095e123e6c67
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/polkit_gnome/polkit-gnome-authentication-agent-1.desktop | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polkit_gnome/polkit-gnome-authentication-agent-1.desktop b/pkgs/by-name/po/polkit_gnome/polkit-gnome-authentication-agent-1.desktop
index 5ddda50cb015..ff5e1b50a315 100644
--- a/pkgs/by-name/po/polkit_gnome/polkit-gnome-authentication-agent-1.desktop
+++ b/pkgs/by-name/po/polkit_gnome/polkit-gnome-authentication-agent-1.desktop
@@ -84,5 +84,5 @@ Terminal=false
 Type=Application
 Categories=
 NoDisplay=true
-OnlyShowIn=GNOME;XFCE;Unity;
+#OnlyShowIn=GNOME;XFCE;Unity;
 AutostartCondition=GNOME3 unless-session gnome
