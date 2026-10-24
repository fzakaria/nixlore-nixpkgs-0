From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Sat, 24 Oct 2026 11:35:32 +0000
Message-ID: <575192.c6383717560@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6383717560
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same with vmware-workstation’s vmmon and vmnet
on a side note, nowhere on the internet are the nix builder exit codes explained, other than like 5 of them and their combinations, i had to dig pretty deep to get here
```
[toimine@adjklfasjga:~]$ nix log /nix/store/n7av7j3p88hn4abnkc45ci5ihl497zf8-linux-6.18.57-modules.drv
structuredAttrs is enabled
created 16 symlinks in user environment
structuredAttrs is enabled
kernel version is 6.18.57
cat: misc/vmmon.ko.cer: No such file or directory
cat: misc/vmnet.ko.cer: No such file or directory
