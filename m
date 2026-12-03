From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw88: install module through modules_install
Date: Thu, 03 Dec 2026 07:29:56 +0000
Message-ID: <596938.patch.9ae37fa81ee3@nixpkgs.nixlore.dev>
In-Reply-To: <596938@nixpkgs.nixlore.dev>
References: <596938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596938/commits/9ae37fa81ee3842f45fc279c8be0768132c1e9d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── net
                        └── wireless
                            └── realtek
                                └── rtw88
                                    ├── rtw_8703b.ko.xz
                                    ├── rtw_8723cs.ko.xz
                                    ├── rtw_8723de.ko.xz
                                    ├── rtw_8723d.ko.xz
                                    ├── rtw_8723ds.ko.xz
                                    ├── rtw_8723du.ko.xz
                                    ├── rtw_8723x.ko.xz
                                    ├── rtw_8812ae.ko.xz
                                    ├── rtw_8812a.ko.xz
                                    ├── rtw_8812au.ko.xz
                                    ├── rtw_8814ae.ko.xz
                                    ├── rtw_8814a.ko.xz
                                    ├── rtw_8814au.ko.xz
                                    ├── rtw_8821ae.ko.xz
                                    ├── rtw_8821a.ko.xz
                                    ├── rtw_8821au.ko.xz
                                    ├── rtw_8821ce.ko.xz
                                    ├── rtw_8821c.ko.xz
                                    ├── rtw_8821cs.ko.xz
                                    ├── rtw_8821cu.ko.xz
                                    ├── rtw_8822be.ko.xz
                                    ├── rtw_8822b.ko.xz
                                    ├── rtw_8822bs.ko.xz
                                    ├── rtw_8822bu.ko.xz
                                    ├── rtw_8822ce.ko.xz
                                    ├── rtw_8822c.ko.xz
                                    ├── rtw_8822cs.ko.xz
                                    ├── rtw_8822cu.ko.xz
                                    ├── rtw_88xxa.ko.xz
                                    ├── rtw_core.ko.xz
                                    ├── rtw_pci.ko.xz
                                    ├── rtw_sdio.ko.xz
                                    └── rtw_usb.ko.xz

10 directories, 33 files
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── net
                        └── wireless
                            └── realtek
                                └── rtw88
                                    ├── rtw_8703b.ko.cer
                                    ├── rtw_8703b.ko.xz
                                    ├── rtw_8723cs.ko.cer
                                    ├── rtw_8723cs.ko.xz
                                    ├── rtw_8723de.ko.cer
                                    ├── rtw_8723de.ko.xz
                                    ├── rtw_8723d.ko.cer
                                    ├── rtw_8723d.ko.xz
                                    ├── rtw_8723ds.ko.cer
                                    ├── rtw_8723ds.ko.xz
                                    ├── rtw_8723du.ko.cer
                                    ├── rtw_8723du.ko.xz
                                    ├── rtw_8723x.ko.cer
                                    ├── rtw_8723x.ko.xz
                                    ├── rtw_8812ae.ko.cer
                                    ├── rtw_8812ae.ko.xz
                                    ├── rtw_8812a.ko.cer
                                    ├── rtw_8812a.ko.xz
                                    ├── rtw_8812au.ko.cer
                                    ├── rtw_8812au.ko.xz
                                    ├── rtw_8814ae.ko.cer
                                    ├── rtw_8814ae.ko.xz
                                    ├── rtw_8814a.ko.cer
                                    ├── rtw_8814a.ko.xz
                                    ├── rtw_8814au.ko.cer
                                    ├── rtw_8814au.ko.xz
                                    ├── rtw_8821ae.ko.cer
                                    ├── rtw_8821ae.ko.xz
                                    ├── rtw_8821a.ko.cer
                                    ├── rtw_8821a.ko.xz
                                    ├── rtw_8821au.ko.cer
                                    ├── rtw_8821au.ko.xz
                                    ├── rtw_8821ce.ko.cer
                                    ├── rtw_8821ce.ko.xz
                                    ├── rtw_8821c.ko.cer
                                    ├── rtw_8821c.ko.xz
                                    ├── rtw_8821cs.ko.cer
                                    ├── rtw_8821cs.ko.xz
                                    ├── rtw_8821cu.ko.cer
                                    ├── rtw_8821cu.ko.xz
                                    ├── rtw_8822be.ko.cer
                                    ├── rtw_8822be.ko.xz
                                    ├── rtw_8822b.ko.cer
                                    ├── rtw_8822b.ko.xz
                                    ├── rtw_8822bs.ko.cer
                                    ├── rtw_8822bs.ko.xz
                                    ├── rtw_8822bu.ko.cer
                                    ├── rtw_8822bu.ko.xz
                                    ├── rtw_8822ce.ko.cer
                                    ├── rtw_8822ce.ko.xz
                                    ├── rtw_8822c.ko.cer
                                    ├── rtw_8822c.ko.xz
                                    ├── rtw_8822cs.ko.cer
                                    ├── rtw_8822cs.ko.xz
                                    ├── rtw_8822cu.ko.cer
                                    ├── rtw_8822cu.ko.xz
                                    ├── rtw_88xxa.ko.cer
                                    ├── rtw_88xxa.ko.xz
                                    ├── rtw_core.ko.cer
                                    ├── rtw_core.ko.xz
                                    ├── rtw_pci.ko.cer
                                    ├── rtw_pci.ko.xz
                                    ├── rtw_sdio.ko.cer
                                    ├── rtw_sdio.ko.xz
                                    ├── rtw_usb.ko.cer
                                    └── rtw_usb.ko.xz

10 directories, 66 files
```

(cherry picked from commit 7d0667c45fb2957a235ad5a711e7d42780c4108b)
---
 pkgs/os-specific/linux/rtw88/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index 9ab37ecad449..07833a24e8aa 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -9,6 +9,7 @@
 
 let
   modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless/realtek/rtw88";
+  KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 in
 stdenv.mkDerivation {
   pname = "rtw88";
@@ -22,21 +23,22 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
+
   makeFlags = kernelModuleMakeFlags ++ [
-    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KSRC=${KSRC}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/net/wireless/realtek/rtw88"
   ];
 
   enableParallelBuilding = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p ${modDestDir}
-    find . -name '*.ko' -exec cp --parents {} ${modDestDir} \;
-    find ${modDestDir} -name '*.ko' -exec xz -f {} \;
+  installTargets = [ "modules_install" ];
 
-    runHook postInstall
-  '';
+  installFlags = [
+    "-C"
+    "${KSRC}"
+    "M=$(PWD)"
+  ];
 
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
