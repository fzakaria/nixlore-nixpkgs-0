From: "tsiridak" <tsiridak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Critical Failure on ASUS N752VX with Kernels Newer than 6.1 (Likely ACPI/IOMMU/CPU Init Hang)
Date: Mon, 15 Dec 2025 07:02:27 +0000
Message-ID: <470820.c3653858713@nixpkgs.nixlore.dev>
In-Reply-To: <470820@nixpkgs.nixlore.dev>
References: <470820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470820#issuecomment-3653858713
X-GitHub-Login: tsiridak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what you are talking? what kernel logs if the system hangs without even a single message?
the info i have provided is related to the fact that even kernel version 6_1 that boots, it detects a DMAR bug at the very beginning but instead of hanging manages to bypass the problem and continue the boot sequence. 
Apparently new kernel versions are less forgiving and hung right there.
Just try to boot on a system like this and y will find yourselves.
