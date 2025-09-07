From: "Michael Stapelberg" <michael@stapelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Sun, 07 Sep 2025 12:21:46 +0000
Message-ID: <440916.patch.91911a34ed72@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916/commits/91911a34ed7291e0507d62ec0ec7d4ebf45d18a0
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/status.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
index 47eabbd83809..21456d873bfa 100644
--- a/pkgs/applications/window-managers/i3/status.nix
+++ b/pkgs/applications/window-managers/i3/status.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-bGf1LK5PE533ZK0cxzZWK+D5d1B5G8IStT80wG6vIgU=";
   };
 
+  separateDebugInfo = true;
   nativeBuildInputs = [
     meson
     ninja
