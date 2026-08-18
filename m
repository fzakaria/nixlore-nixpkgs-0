From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-tmff2: 0.83-unstable-2026-08-09 -> 0.83-unstable-2026-11-23
Date: Tue, 18 Aug 2026 22:17:29 +0000
Message-ID: <554088.patch.d8b84b137cef@nixpkgs.nixlore.dev>
In-Reply-To: <554088@nixpkgs.nixlore.dev>
References: <554088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554088/commits/d8b84b137cef6c6ca9e84c52c54e96efb7e7af67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-tmff2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
index 1903fb900036..da8b5174cc9c 100644
--- a/pkgs/os-specific/linux/hid-tmff2/default.nix
+++ b/pkgs/os-specific/linux/hid-tmff2/default.nix
@@ -9,13 +9,13 @@
 stdenv.mkDerivation {
   pname = "hid-tmff2";
   # https://github.com/Kimplul/hid-tmff2/blob/ca168637fbfb085ebc9ade0c47fa0653dac5d25b/dkms/dkms-install.sh#L12
-  version = "0.83-unstable-2026-08-09";
+  version = "0.83-unstable-2026-11-23";
 
   src = fetchFromGitHub {
     owner = "Kimplul";
     repo = "hid-tmff2";
-    rev = "c5b9b79d4e61b77e0827e81dd676420b3c366743";
-    hash = "sha256-Su4Qr3z28luv+uxvCAfMVtTXVxJUuAj7K0b5F3OTmfs=";
+    rev = "de19c2c3a18e9d1d3dc4e89eae13d8413e3353d2";
+    hash = "sha256-i/OTPiNnwxVm6/+8rD13SfpV/i5s2h4W7nopV8doRWg=";
     # For hid-tminit. Source: https://github.com/scarburato/hid-tminit
     fetchSubmodules = true;
   };
