From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] lxqt-wayland-session: add passthru.providedSessions
Date: Mon, 22 Sep 2025 09:48:20 +0000
Message-ID: <445181.patch.cd6f92a28271@nixpkgs.nixlore.dev>
In-Reply-To: <445181@nixpkgs.nixlore.dev>
References: <445181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445181/commits/cd6f92a28271d0eb17a4ccb5b07870275113a10a
X-GitHub-Login: m-j-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac8ec3325e322e06d09746a259df979948f13716)
---
 pkgs/desktops/lxqt/lxqt-wayland-session/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
index 3eceece293f1..1a4fe48c72e2 100644
--- a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { };
 
+  passthru.providedSessions = [ "lxqt-wayland" ];
+
   meta = {
     homepage = "https://github.com/lxqt/lxqt-wayland-session";
     description = "Files needed for the LXQt Wayland Session";
