From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-ucm-conf: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 11:10:59 +0000
Message-ID: <593569.patch.c6ec5d76b3e3@nixpkgs.nixlore.dev>
In-Reply-To: <593569@nixpkgs.nixlore.dev>
References: <593569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593569/commits/c6ec5d76b3e3c7135ae9caab378153c1ae9a2df1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index 0b6297a72415..a6a3177868f7 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -45,6 +45,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     url = "https://www.alsa-project.org/files/pub/lib/";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.alsa-project.org/";
     changelog = "https://github.com/alsa-project/alsa-ucm-conf/releases/tag/v${finalAttrs.version}";
