From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.linuxPackages: kernel module fixes
Date: Fri, 05 Sep 2025 17:15:07 +0000
Message-ID: <440075.c3259182667@nixpkgs.nixlore.dev>
In-Reply-To: <440075@nixpkgs.nixlore.dev>
References: <440075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440075#issuecomment-3259182667
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`inuxKernel.packages.linux_5_4.ch9344` fails due to:
```
linux-config> warning: unused option: 9P_FSCACHE
linux-config> error: option not set correctly: CROS_EC (wanted 'm', got 'y')
linux-config> error: unused option: DEVICE_PRIVATE
linux-config> error: unused option: DRM_AMD_DC_DCN1_0
linux-config> error: unused option: DRM_AMD_DC_DCN2_0
linux-config> error: unused option: DRM_AMD_DC_DCN2_1
linux-config> error: unused option: DRM_NOUVEAU_SVM
linux-config> warning: unused option: DRM_VBOXVIDEO
linux-config> error: unused option: KERNEL_XZ
linux-config> warning: unused option: KEXEC_JUMP
linux-config> error: unused option: MEMORY_HOTREMOVE
linux-config> error: unused option: NET_ACT_BPF
linux-config> warning: unused option: PARAVIRT_SPINLOCKS
linux-config> error: unused option: PCI_P2PDMA
linux-config> warning: unused option: PCI_XEN
linux-config> error: unused option: RANDOM_TRUST_CPU
linux-config> warning: unused option: VBOXGUEST
linux-config> warning: unused option: XEN_HAVE_PVMMU
linux-config> warning: unused option: XEN_MCE_LOG
linux-config> warning: unused option: XEN_PVH
linux-config> warning: unused option: XEN_PVHVM
linux-config> warning: unused option: XEN_SAVE_RESTORE
linux-config> error: unused option: ZONE_DEVICE
```
