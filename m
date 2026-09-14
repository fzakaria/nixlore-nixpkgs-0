From: "rem719" <christianonicolas746@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wmclock: enable strict deps and structured attrs
Date: Mon, 14 Sep 2026 17:36:54 +0000
Message-ID: <563278.patch.2180d6b72185@nixpkgs.nixlore.dev>
In-Reply-To: <563278@nixpkgs.nixlore.dev>
References: <563278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563278/commits/2180d6b721858a4fb45f2d8db60578df9026fd84
X-GitHub-Login: rem719
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmclock/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wm/wmclock/package.nix b/pkgs/by-name/wm/wmclock/package.nix
index 3a6f08d491d5..116439c59ab6 100644
--- a/pkgs/by-name/wm/wmclock/package.nix
+++ b/pkgs/by-name/wm/wmclock/package.nix
@@ -12,6 +12,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "wmclock";
   version = "1.0.16";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://www.dockapps.net/download/wmclock-${finalAttrs.version}.tar.gz";
