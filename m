From: "BradMyrick" <brad.myrick@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kasmweb: 1.15.0 -> 1.18.1
Date: Fri, 17 Apr 2026 17:05:06 +0000
Message-ID: <510967.patch.a244e9a88580@nixpkgs.nixlore.dev>
In-Reply-To: <510967@nixpkgs.nixlore.dev>
References: <510967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510967/commits/a244e9a885805f03ac79dcad4ca2c8147cd54808
X-GitHub-Login: BradMyrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Kasm Workspaces from 1.15.0 to 1.18.1.

Key changes since 1.15.0:
- Updated Apache Guacamole to v1.5.5 (RDP Gateway Update)
- Added SmartCard Passthrough for container sessions and web-native Windows sessions
- Session Container Logging in the UI
- Draining Mode & Agent Rotation for autoscaled Docker Agents
- Workspace Labels for better organization
- Bulk Import for users and servers
- New workspace images: Debian Trixie, Fedora 41, Obsidian, Cyberbro
- Vulkan support for Chromium-based browsers (GPU acceleration)
- Removed Redis requirements (Share server support deprecated)
- Various bug fixes and security improvements

Full release notes:
https://docs.kasm.com/docs/release_notes/1.18.0
https://docs.kasm.com/docs/release_notes/1.18.1
---
 pkgs/by-name/ka/kasmweb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kasmweb/package.nix b/pkgs/by-name/ka/kasmweb/package.nix
index c0f4f7612615..b514cb50cc61 100644
--- a/pkgs/by-name/ka/kasmweb/package.nix
+++ b/pkgs/by-name/ka/kasmweb/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation rec {
   pname = "kasmweb";
-  version = "1.15.0";
-  build = "06fdc8";
+  version = "1.18.1";
+  build = "d09dbc";
 
   src = fetchzip {
     url = "https://kasm-static-content.s3.amazonaws.com/kasm_release_${version}.${build}.tar.gz";
-    sha256 = "sha256-7z5lc4QEpQQdVGMEMc04wXlJTK5VXJ4rufZmDEflJLw=";
+    sha256 = "sha256-/PPc9tdf47DHKdZDcPDy7D6upbLaIKYIYQXqyVDPZkc=";
   };
 
   dontConfigure = true;
