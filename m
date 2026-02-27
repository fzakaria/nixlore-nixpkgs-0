From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Fri, 27 Feb 2026 07:12:02 +0000
Message-ID: <493017.c3971238883@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3971238883
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: Git tree '/home/mcguyver/src/nix-config' is dirty
Checking switch inhibitors... done
cleaning /boot/limine/xen
Traceback (most recent call last):
  File "/nix/store/l1237zl6ncrd2vgq2jarr1y1aylfb5a6-limine-install.py", line 676, in <module>
    main()
    ~~~~^^
  File "/nix/store/l1237zl6ncrd2vgq2jarr1y1aylfb5a6-limine-install.py", line 665, in main
    install_bootloader()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/l1237zl6ncrd2vgq2jarr1y1aylfb5a6-limine-install.py", line 608, in install_bootloader
    efibootmgr_output = subprocess.check_output([
        efibootmgr,
    ...<6 lines>...
        '-o', boot_order,
    ], stderr=subprocess.STDOUT, universal_newlines=True)
  File "/nix/store/jngi3b58h7iw727mrk42pnfbg6gv5r7m-python3-3.13.11-env/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/jngi3b58h7iw727mrk42pnfbg6gv5r7m-python3-3.13.11-env/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/c41lpawhs65ny7lr7xy9v2sv6zf4lfxb-efibootmgr-18/bin/efibootmgr', '-c', '-b', '0003', '-d', '/dev/nvme0n1', '-p', '1', '-l', '\\efi\\limine\\BOOTX64.EFI', '-L', 'Limine', '-o', '0003,0002,0000,2001,3002,3003,2002,2004']' returned non-zero exit status 8.
Failed to install bootloader
```
