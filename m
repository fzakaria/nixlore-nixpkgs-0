From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nrfutil: binary not patched to run
Date: Thu, 28 Aug 2025 21:38:02 +0000
Message-ID: <437836.c3235014488@nixpkgs.nixlore.dev>
In-Reply-To: <437836@nixpkgs.nixlore.dev>
References: <437836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437836#issuecomment-3235014488
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, even creating the dir outside the `/nix/store` does not make it work.

```
[nix-shell:~/nixpkgs]$ sudo ls /opt/SEGGER/JLink
libjlinkarm.so	libjlinkarm.so.8  libjlinkarm.so.8.10.0

[nix-shell:~/nixpkgs]$ nrfutil device device-info
Error: One or more device info tasks failed:
 * 1057750274: Worker died prematurely (Generic)


[nix-shell:~/nixpkgs]$ sudo nrfutil device device-info
Error: nrfutil command `device` not found. See `nrfutil list` for full list of installed commands, `nrfutil search` for installable commands, and `nrfutil install` for installation of new commands.

Caused by:
    Subcommand nrfutil-device not found
```
