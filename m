From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qalculate-gtk: add 2 semantic spacings
Date: Wed, 29 Apr 2026 05:23:36 +0000
Message-ID: <514649.patch.f3463053c54c@nixpkgs.nixlore.dev>
In-Reply-To: <514649@nixpkgs.nixlore.dev>
References: <514649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514649/commits/f3463053c54c93acbf65c9efaa233a526494830c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Miles Wirht <regime_skylark.0y@icloud.com>
---
 pkgs/by-name/qa/qalculate-gtk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
index cbbe1ae1cfd8..756abf435643 100644
--- a/pkgs/by-name/qa/qalculate-gtk/package.nix
+++ b/pkgs/by-name/qa/qalculate-gtk/package.nix
@@ -30,11 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
   buildInputs = [
     libqalculate
     gtk3
     curl
   ];
+
   enableParallelBuilding = true;
 
   meta = {
