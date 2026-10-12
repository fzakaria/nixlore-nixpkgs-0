From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Mon, 12 Oct 2026 22:58:30 +0000
Message-ID: <571181.c6134228896@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#issuecomment-6134228896
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A nixosTests.installer.simpleUefiSystemdBoot

...

kernel version is 6.18.55
cat: extra/spl.ko.cer: No such file or directory
cat: extra/zfs.ko.cer: No such file or directory
error: Cannot build '/nix/store/6ycdd289s978p9swcmpqgdg3759l5ww6-linux-6.18.55-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/6x4ypsv4zvkgj7z3lvgrraa5j0ddn2yc-linux-6.18.55-modules
```
