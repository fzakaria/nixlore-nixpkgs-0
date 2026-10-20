From: "AbdulrahmanNahhas" <AbdulrahmanNahhas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 20 Oct 2026 16:51:26 +0000
Message-ID: <575192.c6296269479@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6296269479
X-GitHub-Login: AbdulrahmanNahhas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem
```
linux-7.2.11-modules> cat: kernel/drivers/hid/razeraccessory.ko.cer: No such file or directory
linux-7.2.11-modules> cat: kernel/drivers/hid/razermouse.ko.cer: No such file or directory
linux-7.2.11-modules> cat: kernel/drivers/hid/razerkraken.ko.cer: No such file or directory
linux-7.2.11-modules> cat: kernel/drivers/hid/razerkbd.ko.cer: No such file or directory

error: Cannot build '/nix/store/9s66gl7fgx361lcc7hfd8lsjm7qb2aaj-linux-7.2.11-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/d86vg24r34qq6ls0156jkhmabf8xs3qb-linux-7.2.11-modules
```
