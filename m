From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 10:15:46 +0000
Message-ID: <575192.c6313535054@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6313535054
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another affected package is`yt6801` (Linux 7.3, nixos-unstable 02c087f), which `nixos-hardware`'s TUXEDO InfinityBook modules add to `boot.extraModulePackages`:

```
cat: kernel/drivers/net/ethernet/motorcomm/yt6801.ko.cer: No such file or directory
```

Its output contains `kernel/drivers/net/ethernet/motorcomm/yt6801.ko.xz` but no `.ko.cer`.
