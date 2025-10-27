From: "Alyssa Evans" <alyda@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracy: 0.11.1 -> 0.12.2
Date: Mon, 27 Oct 2025 04:43:42 +0000
Message-ID: <456083.patch.0b7f03bf73dc@nixpkgs.nixlore.dev>
In-Reply-To: <456083@nixpkgs.nixlore.dev>
References: <456083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456083/commits/0b7f03bf73dcf12263c67f8bc7d5fba323696c20
X-GitHub-Login: alycda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index 8277793d3b25..bf691b09813c 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -28,13 +28,13 @@ assert withGtkFileSelector -> stdenv.hostPlatform.isLinux;
 
 stdenv.mkDerivation rec {
   pname = if withWayland then "tracy-wayland" else "tracy-glfw";
-  version = "0.11.1";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "wolfpld";
     repo = "tracy";
     rev = "v${version}";
-    hash = "sha256-HofqYJT1srDJ6Y1f18h7xtAbI/Gvvz0t9f0wBNnOZK8=";
+    hash = "sha256-CWF3Zbpf8aptoSjZujxggWbF7wWsKOK7d/eRJp1ESVI=";
   };
 
   patches = lib.optional (
