From: "vaelendev" <vaelendev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD Radeon RX 6700 GPU timeout and Vulkan ICD discovery failure on NixOS
Date: Fri, 02 Jan 2026 18:29:32 +0000
Message-ID: <475609.c3705989777@nixpkgs.nixlore.dev>
In-Reply-To: <475609@nixpkgs.nixlore.dev>
References: <475609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475609#issuecomment-3705989777
X-GitHub-Login: vaelendev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vaelen@foxdroid:/home/vaelen ❯ sudo dmesg | grep -i smu
[sudo] password for vaelen:
[    6.640814] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 4 <smu_v11_0_0> (smu)
[    8.959626] amdgpu 0000:0a:00.0: amdgpu: smu driver if version = 0x0000000e, smu fw if version = 0x00000012, smu fw program = 0, version = 0x00413f00 (65.63.0)
[    8.959629] amdgpu 0000:0a:00.0: amdgpu: SMU driver if version not matched
[    9.012289] amdgpu 0000:0a:00.0: amdgpu: SMU is initialized successfully!
vaelen@foxdroid:/home/vaelen ❯                                         01/02/2026 07:29:20 PM

Idk if it can cause my issue
