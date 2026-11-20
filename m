From: "Benjamin Doron" <benjamin.doron@9elements.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs: linuxPackages.vmware: workstation-25h2-20251015 -> workstation-26h1
Date: Fri, 20 Nov 2026 01:58:37 +0000
Message-ID: <590704.patch.b3c31b5e4b74@nixpkgs.nixlore.dev>
In-Reply-To: <590704@nixpkgs.nixlore.dev>
References: <590704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590704/commits/b3c31b5e4b74d578f4a7c7d1ef73924ae149f4d2
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "-unstable-" pattern doesn't apply here, this repo doesn't get
regular commits (because there's also no need). So, drop the date suffix.

Signed-off-by: Benjamin Doron <benjamin.doron@9elements.com>
---
 pkgs/os-specific/linux/vmware/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index 37d7f43fc931..3335cb6d3184 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation {
-  pname = "vmware-modules";
-  version = "workstation-25h2-20251015-${kernel.version}";
+  pname = "vmware-host-modules";
+  version = "workstation-26h1-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "philipl";
     repo = "vmware-host-modules";
-    rev = "5c80f597017882f76e9c7ffd48a292a4b7c860fe";
-    hash = "sha256-EFOkzwul1QCaKUBwFqH8uIsIUcvtEmxYVaE/OdoHdZI=";
+    rev = "445dd811f354405e40ab59edc3c531c0535a5b83";
+    hash = "sha256-dDw0XnvfDGzQ5/lYyDja8xUuarvXllE+xJOdTDt8E5M=";
   };
 
   hardeningDisable = [ "pic" ];
