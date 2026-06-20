From: "fukege" <fukege270@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: fix missing libXcursor and libXi dependency
Date: Sat, 20 Jun 2026 06:16:20 +0000
Message-ID: <533513.patch.31b380c7c2c8@nixpkgs.nixlore.dev>
In-Reply-To: <533513@nixpkgs.nixlore.dev>
References: <533513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533513/commits/31b380c7c2c8e5d841b232b846f4f0cce588c1af
X-GitHub-Login: fukege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 91ee8455fb1c..13f614e55a06 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -9,6 +9,8 @@
   libinput,
   libxkbcommon,
   libgbm,
+  libxcursor,
+  libxi,
   versionCheckHook,
   nix-update-script,
   pango,
@@ -63,6 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libinput
     libxkbcommon
     libgbm
+    libxcursor
+    libxi
     pango
     seatd
     wayland # For libwayland-client
