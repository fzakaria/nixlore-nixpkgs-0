From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] qubes-gui-daemon: use python3Packages
Date: Wed, 11 Sep 2024 15:55:58 +0000
Message-ID: <341215.patch.004d2a9f5e0a@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/004d2a9f5e0ade0dc1bced91352ed8a2542db28d
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-gui-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qubes-gui-daemon/package.nix b/pkgs/by-name/qu/qubes-gui-daemon/package.nix
index 4f943389687f..eadf5054e903 100644
--- a/pkgs/by-name/qu/qubes-gui-daemon/package.nix
+++ b/pkgs/by-name/qu/qubes-gui-daemon/package.nix
@@ -14,13 +14,13 @@
   help2man,
   pulseaudio,
   qubes-core-qubesdb,
-  python3,
+  python3Packages,
   runCommand,
   xwayland,
   makeWrapper,
 }:
 let
-  inherit (python3.pkgs) wrapPython xcffib qubes-imgconverter;
+  inherit (python3Packages) wrapPython xcffib qubes-imgconverter;
 
   version = "4.3.3";
   src = fetchFromGitHub {
