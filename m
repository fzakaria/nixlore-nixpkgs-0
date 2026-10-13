From: "contrafiat" <aron.gahagan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-desktopeditors: add libGL to FHS env
Date: Tue, 13 Oct 2026 15:20:38 +0000
Message-ID: <573631.patch.9ffe562eae57@nixpkgs.nixlore.dev>
In-Reply-To: <573631@nixpkgs.nixlore.dev>
References: <573631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573631/commits/9ffe562eae57eb6001a479f76cecc50e54d29036
X-GitHub-Login: contrafiat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 4aa26c9a03ba..4a4072f4346d 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -25,6 +25,7 @@
   gst_all_1,
   gtk2,
   gtk3,
+  libGL,
   libnotify,
   libpulseaudio,
   libudev0-shim,
@@ -194,6 +195,7 @@ buildFHSEnv {
   targetPkgs = pkgs': [
     curl
     derivation
+    libGL
   ];
 
   runScript = "/bin/onlyoffice-desktopeditors";
