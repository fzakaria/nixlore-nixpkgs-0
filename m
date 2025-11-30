From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.261.03 -> 535.274.02
Date: Sun, 30 Nov 2025 12:14:10 +0000
Message-ID: <451618.c3592501446@nixpkgs.nixlore.dev>
In-Reply-To: <451618@nixpkgs.nixlore.dev>
References: <451618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451618#issuecomment-3592501446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz I just tried to use the modern nvidia drivers (version 580) with my GeForce MX150 (Pascal) GPU, and I get `dmesg` errors:

```
[15078.188915] nvidia 0000:02:00.0: probe with driver nvidia failed with error -1
[15078.188965] NVRM: The NVIDIA probe routine failed for 1 device(s).
[15078.188966] NVRM: None of the NVIDIA devices were initialized.
[15078.189849] nvidia-nvlink: Unregistered Nvlink Core, major device number 236
[15078.683116] nvidia-nvlink: Nvlink Core is being initialized, major device number 236
[15078.683124] NVRM: The NVIDIA GPU 0000:02:00.0 (PCI ID: 10de:1d12)
               NVRM: nvidia.ko because it does not include the required GPU
               NVRM: www.nvidia.com.
```

Are we sure that 575 will drop support for my only 5+ years old ASUS zenbook laptop? I read [the link you gave](https://endoflife.date/nvidia) and I can't find any other evidence for this statement, and I actually found a contradicting statement:

https://nvidia.custhelp.com/app/answers/detail/a_id/5676

But I'm not sure it is relevant for my hardware.
