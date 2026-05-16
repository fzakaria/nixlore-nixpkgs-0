From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hwatch: 0.3.19 -> 0.4.2
Date: Sat, 16 May 2026 02:24:52 +0000
Message-ID: <520697.patch.c350a4185d2b@nixpkgs.nixlore.dev>
In-Reply-To: <520697@nixpkgs.nixlore.dev>
References: <520697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520697/commits/c350a4185d2b62774fdc3122886b6d42e5c8de43
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hw/hwatch/package.nix b/pkgs/by-name/hw/hwatch/package.nix
index 99a44fe7b7a9..6366b58731fc 100644
--- a/pkgs/by-name/hw/hwatch/package.nix
+++ b/pkgs/by-name/hw/hwatch/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hwatch";
-  version = "0.3.19";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "blacknon";
     repo = "hwatch";
     tag = finalAttrs.version;
-    hash = "sha256-lMsBzMDMgpHxcQFtfZ4K7r2WRUaVR8Ry/kPvwfzPObI=";
+    hash = "sha256-ic83D46CGDWRqcNJt/KcMEsnKj6rO/LsTNm247YK/Qs=";
   };
 
-  cargoHash = "sha256-UnaZZEmX5XoTVFLEFj5JkJXJkjoUBwzJokfffJTPP4M=";
+  cargoHash = "sha256-xJZpZPhjU81cb00O/FE0QGOsRKY9BG4oGMk2jNy2skw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
