From: "aiwao" <233898056+aiwao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad: 2025.14 -> 2026.1
Date: Thu, 19 Mar 2026 15:54:49 +0000
Message-ID: <501345.patch.b1d1d94e6eb3@nixpkgs.nixlore.dev>
In-Reply-To: <501345@nixpkgs.nixlore.dev>
References: <501345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501345/commits/b1d1d94e6eb377561d1f1ffafcb197764609885c
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad/mullvad.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index 78a3c36cd698..7ba5ce0be5e2 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -27,17 +27,17 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "mullvad";
-  version = "2025.14";
+  version = "2026.1";
 
   src = fetchFromGitHub {
     owner = "mullvad";
     repo = "mullvadvpn-app";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-9HPOhhtbo7BocycuO7IgjyfWHXBh/5YQDNJ/VwKnKG0=";
+    hash = "sha256-gQpeCcSHxvdyWpzHESHHRkYaGlJxl1UwYawX+1rfHlI=";
   };
 
-  cargoHash = "sha256-PzUVwx72qkUDKCZ8hfpVT0bqnuakaitPedInn/EfW3o=";
+  cargoHash = "sha256-L07dNs9OBFFpwo3uOKoACqRIHY/MZv2ESYrequJGD3U=";
 
   cargoBuildFlags = [
     "-p mullvad-daemon --bin mullvad-daemon"
