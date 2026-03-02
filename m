From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: does not detect discrete gpu
Date: Mon, 02 Mar 2026 18:06:07 +0000
Message-ID: <494812.c3986017645@nixpkgs.nixlore.dev>
In-Reply-To: <494812@nixpkgs.nixlore.dev>
References: <494812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494812#issuecomment-3986017645
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, thanks for the report.
> 
> `62.0` was merged yesterday ([#491902](https://github.com/NixOS/nixpkgs/pull/491902)), I will wait until you confirm whether it has been fixed or not before investigating.

WOOO it works!!!!
```
Official Package: false
Version: '62.0'
DE/WM: plasma
Display:
    X.org: true
    X.org (port): :0
    Wayland: true
Graphics:
    vendors:
        amd: &amp;id002
            vendor: amd
            envs:
                DRI_PRIME: '1'
            icd: /run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json:/run/opengl-driver-32/share/vulkan/icd.d/radeon_icd.i686.json
        intel: &amp;id001
            vendor: intel
            envs:
                DRI_PRIME: '1'
            icd: /run/opengl-driver/share/vulkan/icd.d/intel_hasvk_icd.x86_64.json:/run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json:/run/opengl-driver-32/share/vulkan/icd.d/intel_hasvk_icd.i686.json:/run/opengl-driver-32/share/vulkan/icd.d/intel_icd.i686.json
    prime:
        integrated: *id001
        discrete: *id002
Kernel:
    Type: Linux
    Version: 6.18.15
Disk:
    Total: 12548534272
    Free: 12548534272
RAM:
    MemTotal: 23.4GiB
    MemAvailable: 20.5GiB
Bottles_envs: null
```
Woah:) Now I have like 3-6 more fps in outer wilds haha:)
