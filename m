From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bottles-unwrapped: add support for obs-vkcapture
Date: Tue, 04 Aug 2026 19:33:09 +0000
Message-ID: <549270.patch.3105cf68c8c2@nixpkgs.nixlore.dev>
In-Reply-To: <549270@nixpkgs.nixlore.dev>
References: <549270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549270/commits/3105cf68c8c2f73ee152671b3eea3be183190748
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 2e94cf617ffd..f250c351bf1a 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -29,6 +29,7 @@
   vmtouch,
   libportal,
   libportal-gtk4,
+  obs-studio-plugins,
   nix-update-script,
   removeWarningPopup ? false,
 }:
@@ -113,6 +114,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mangohud
       vmtouch
       fvs2
+      obs-studio-plugins.obs-vkcapture
 
       # Undocumented (subprocess.Popen())
       lsb-release
