From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-user-dirs: enable strictDeps, __structuredAttrs
Date: Mon, 30 Nov 2026 07:21:15 +0000
Message-ID: <595434.patch.a8598ba122f7@nixpkgs.nixlore.dev>
In-Reply-To: <595434@nixpkgs.nixlore.dev>
References: <595434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595434/commits/a8598ba122f761aaa13c9167a77ec452d40330f0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xd/xdg-user-dirs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
index 855144f5ace2..6ba46489a729 100644
--- a/pkgs/by-name/xd/xdg-user-dirs/package.nix
+++ b/pkgs/by-name/xd/xdg-user-dirs/package.nix
@@ -57,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "X-systemd-skip=true" "X-systemd-skip=false"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://freedesktop.org/wiki/Software/xdg-user-dirs";
     description = "Tool to help manage well known user directories like the desktop folder and the music folder";
