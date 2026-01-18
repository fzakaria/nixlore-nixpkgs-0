From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Sun, 18 Jan 2026 06:30:43 +0000
Message-ID: <434560.rc2702160260@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2702160260
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix

```suggestion
      --replace-fail '/usr/bin/evdev-joystick' '${lib.getExe' linuxConsoleTools "evdev-joystick"}' \
      --replace-fail '/bin/sh' '${lib.getExe' bashNonInteractive "bash"}'
```
