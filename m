From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 03:58:58 +0000
Message-ID: <429189.rc2241474052@nixpkgs.nixlore.dev>
In-Reply-To: <429189.rc2241450163@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.rc2241450163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2241474052
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-os/qemu-vm.nix b/nixos/tests/nixos-test-driver/multi-os/qemu-vm.nix
> @@ -0,0 +1,352 @@
> [...]
> +      "-machine"
> +      "q35,accel=kvm"
> +      "-usb" "-device" "usb-kbd" "-device" "usb-tablet" "-device" "usb-tablet"
> +      "-cpu" "Penryn,kvm=on,vendor=GenuineIntel,+invtsc,vmware-cpuid-freq=on,+ssse3,+sse4.2,+popcnt,+avx,+aes,+xsave,+xsaveopt,check"
> +      "-device" "usb-ehci,id=ehci"
> +      "-device" "nec-usb-xhci,id=xhci"
> +      "-global" "nec-usb-xhci.msi=off"
> +      "-device" ''isa-applesmc,osk="ourhardworkbythesewordsguardedpleasedontsteal(c)AppleComputerInc"''

After reading about the Psystar Corporation, it sounds like they were grifters and this string is now publicly available in court filings:

https://web.archive.org/web/20201108001726/https://www.rcfp.org/wp-content/uploads/imported/20120105_202426_apple_sealing.pdf

Some relevant links:

https://dortania.github.io/OpenCore-Install-Guide/why-oc.html#legality-of-hackintoshing
https://www.contrib.andrew.cmu.edu/~somlo/OSXKVM/#sec_4
https://en.wikipedia.org/wiki/Hackintosh#Legal_issues_and_Apple's_objections
https://en.wikipedia.org/wiki/Psystar_Corporation
