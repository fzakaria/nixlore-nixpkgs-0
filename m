From: "Lythe Marvin L. Lacre" <vcs@4rsxyzt.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod: include information about the Kconfig
Date: Fri, 30 Oct 2026 21:42:31 +0000
Message-ID: <581152.patch.ae8b68c23ccc@nixpkgs.nixlore.dev>
In-Reply-To: <581152@nixpkgs.nixlore.dev>
References: <581152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581152/commits/ae8b68c23ccca9f4625697034456092dd25a0f44
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 27b2a03dd6c1..99f49d5b6078 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -11,7 +11,9 @@ let
   # These names are how they are designated in https://xanmod.org.
 
   # NOTE: When updating these, please also take a look at the changes done to
-  # kernel config in the xanmod version commit
+  # kernel config in the xanmod version commit at
+  # https://gitlab.com/xanmod/linux/-/blob/${version}/CONFIGS/x86_64/config
+  # where version is majorMinor, e.g. 6.18 or 7.2
   variants = {
     # ./update-xanmod.sh lts
     lts = {
