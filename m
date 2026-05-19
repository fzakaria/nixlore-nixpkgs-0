From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps: fix host path for locale
Date: Tue, 19 May 2026 13:37:15 +0000
Message-ID: <521947.patch.2a5eb3c14107@nixpkgs.nixlore.dev>
In-Reply-To: <521947@nixpkgs.nixlore.dev>
References: <521947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521947/commits/2a5eb3c14107dd143b465026cdb3a387710ac5c4
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps/fix-host-path.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linyaps/fix-host-path.patch b/pkgs/by-name/li/linyaps/fix-host-path.patch
index 3e9227c2465d..dd3c460362ec 100644
--- a/pkgs/by-name/li/linyaps/fix-host-path.patch
+++ b/pkgs/by-name/li/linyaps/fix-host-path.patch
@@ -25,9 +25,9 @@ index 787e70cb..a71df46a 100644
 -        "/var/cache/fontconfig",
 +    std::unordered_map<std::filesystem::path, std::string> statics{
 +        { "/etc/machine-id", "" },
-+        { "/usr/lib/locale", "" },
 +        { "/var/cache/fontconfig", "" },
 +
++        { "/run/current-system/sw/lib/locale", "/usr/lib/locale"},
 +        { "/run/current-system/sw/share/X11/fonts", "/usr/share/fonts" },
 +        { "/run/current-system/sw/share/icons", "/usr/share/icons" },
 +        { "/run/current-system/sw/share/themes", "/usr/share/themes" },
