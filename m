From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: networkmanager-vpnc
Date: Fri, 16 Jan 2026 03:32:48 +0000
Message-ID: <253980.c3757962642@nixpkgs.nixlore.dev>
In-Reply-To: <253980@nixpkgs.nixlore.dev>
References: <253980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253980#issuecomment-3757962642
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -E 'with import ./. {}; networkmanager-vpnc.override { withGnome = false; }'`

```nix
error: builder for '/nix/store/m1l9bn4lwg8flrfhbgzwqzah516r6aqb-NetworkManager-vpnc-1.4.0.drv' failed with exit code 1;
       last 25 log lines:
       > checking if the linker (ld -m elf_x86_64) is GNU ld... yes
       > checking for shared library run path origin... done
       > checking 32-bit host C ABI... no
       > checking how to run the C preprocessor... gcc -E
       > checking for egrep -e... (cached) /nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin/grep -E
       > checking for ELF binary format... yes
       > checking for the common suffixes of directories in the library search path... lib,lib,lib
       > checking for CFPreferencesCopyAppValue... no
       > checking for CFLocaleCopyPreferredLanguages... no
       > checking for GNU gettext in libc... yes
       > checking whether to use NLS... yes
       > checking where the gettext function comes from... libc
       > checking pkg-config is at least version 0.9.0... yes
       > checking for gmodule-2.0 glib-2.0 >= 2.34... no
       > configure: error: Package requirements (gmodule-2.0 glib-2.0 >= 2.34) were not met:
       >
       > No package 'gmodule-2.0' found
       > No package 'glib-2.0' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables GLIB_CFLAGS
       > and GLIB_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run:
          nix log /nix/store/m1l9bn4lwg8flrfhbgzwqzah516r6aqb-NetworkManager-vpnc-1.4.0.drv
```
