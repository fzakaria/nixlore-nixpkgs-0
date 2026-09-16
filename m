From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSmartControl: error on launch
Date: Wed, 16 Sep 2026 18:31:38 +0000
Message-ID: <477289.c5702566903@nixpkgs.nixlore.dev>
In-Reply-To: <477289@nixpkgs.nixlore.dev>
References: <477289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477289#issuecomment-5702566903
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@NicoWeio](https://github.com/NicoWeio) did you test with NixOS 26.05 ? Shall I close this issue?

I still have this issue that occurs in launch:
```
[nprevail@nixos:~]$ gsmartcontrol
<warn>  [hz] Warning: exit: Device open failed, or device did not return an IDENTIFY DEVICE structure.
<warn>  [hz] Warning: exit: Device open failed, or device did not return an IDENTIFY DEVICE structure.
<warn>  [hz] Warning: exit: Device open failed, or device did not return an IDENTIFY DEVICE structure.
<warn>  [app] {anonymous}::read_proc_scsi_sg_devices_file(): Sg devices file doesn't exist.
```
I have `smartmontools` in my nix config file, as well as `gsmartcontrol`.

I'm on 26.05.
