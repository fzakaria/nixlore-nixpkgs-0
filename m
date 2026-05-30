From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add pretentiousUsername to supercollider maintainers
Date: Sat, 30 May 2026 20:38:24 +0000
Message-ID: <526115.patch.359b99085254@nixpkgs.nixlore.dev>
In-Reply-To: <526115@nixpkgs.nixlore.dev>
References: <526115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526115/commits/359b99085254d920655a805b072413cb5464d784
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 24a047691af6..dd4bb7c5367f 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -124,7 +124,7 @@ stdenv.mkDerivation rec {
     description = "Programming language for real time audio synthesis";
     homepage = "https://supercollider.github.io";
     changelog = "https://github.com/supercollider/supercollider/blob/Version-${version}/CHANGELOG.md";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pretentiousUsername ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
   };
