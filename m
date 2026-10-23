From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: enable structuredAttrs
Date: Fri, 23 Oct 2026 11:25:42 +0000
Message-ID: <577776.patch.f3e419313cff@nixpkgs.nixlore.dev>
In-Reply-To: <577776@nixpkgs.nixlore.dev>
References: <577776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577776/commits/f3e419313cff564306473f4645af729b1e320c48
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 2e1f36b7831e..0f63c6090144 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -178,6 +178,8 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-launch = "${dbus.lib}/bin/dbus-launch";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Simple interprocess messaging system";
     homepage = "https://www.freedesktop.org/wiki/Software/dbus/";
