From: "sophiebsw" <sophiebsw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplenote: remove ignored __structuredAttrs and strictDeps args
Date: Thu, 23 Jul 2026 19:04:31 +0000
Message-ID: <544967.patch.a35c0b093997@nixpkgs.nixlore.dev>
In-Reply-To: <544967@nixpkgs.nixlore.dev>
References: <544967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544967/commits/a35c0b09399753ba5d98fe14e87ecbee5b748ae7
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplenote/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index 3818dfb1e247..e5d00d23171b 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -20,9 +20,6 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/${pname}.desktop \
