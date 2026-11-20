From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udp-over-tcp: 0.4.0 -> 0.5.0
Date: Fri, 20 Nov 2026 13:14:14 +0000
Message-ID: <590852.patch.d29fcbfdab6d@nixpkgs.nixlore.dev>
In-Reply-To: <590852@nixpkgs.nixlore.dev>
References: <590852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590852/commits/d29fcbfdab6df51f78d2f0ad74cf189f71244c9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udp-over-tcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ud/udp-over-tcp/package.nix b/pkgs/by-name/ud/udp-over-tcp/package.nix
index 3f16a146ae84..5ff9ff9b61eb 100644
--- a/pkgs/by-name/ud/udp-over-tcp/package.nix
+++ b/pkgs/by-name/ud/udp-over-tcp/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "udp-over-tcp";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "mullvad";
     repo = "udp-over-tcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nlLo5/CpieBuRpQyd0eybfkltZyt4qeiupkbtfL/qWE=";
+    hash = "sha256-+1jbBOLQ7uB1QxqiOHRO5vkGChl26z/AZkjxvG07P0c=";
   };
 
-  cargoHash = "sha256-s72C+7q56dSwrmkUBy871rF1MvPkhg8780S+dN/ETh0=";
+  cargoHash = "sha256-CI+wm574J5qsTaEODlm2UqvD9KN8gZJ8e500aFdx35E=";
   cargoBuildFlags = [
     "--bins"
     "--features"
