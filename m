From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.vmware: workstation-17.6.3-20250608 -> workstation-17.6.3-20250728
Date: Sat, 02 Aug 2025 16:47:47 +0000
Message-ID: <430415.patch.a83556724730@nixpkgs.nixlore.dev>
In-Reply-To: <430415@nixpkgs.nixlore.dev>
References: <430415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430415/commits/a835567247302417bfbecc304493042aedcc490d
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/vmware/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index c434c6528589..95c700e7bafa 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vmware-modules";
-  version = "workstation-17.6.3-20250608-${kernel.version}";
+  version = "workstation-17.6.3-20250728-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "philipl";
     repo = "vmware-host-modules";
-    rev = "e08764f84df3bd14407291e02346b7c5c54d0bf6";
-    hash = "sha256-RDVKropC+VOv1uJijOGlLt6iqZI8Cm9aWlbmvZj2CSk=";
+    rev = "6797e552638a28d1fa1e9ebd7ab5d3c628671ba0";
+    hash = "sha256-KCLxAF6UtNIdKcDoANviln2RJuz1Ld8jq5QFW9ONghs=";
   };
 
   hardeningDisable = [ "pic" ];
