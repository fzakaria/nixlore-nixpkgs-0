From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 02 Feb 2026 13:28:04 +0000
Message-ID: <484191.c3835124244@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3835124244
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by that?

The console return to it's default behaviour after reboot. So when I changed (I had this experience before at the time I created my issue)  I have the € when I switched to the console just after the build but lost it after reboot.

To be clear:

1. I added console.useXkbConfig = true; to the config
2. then `nixos-rebuild switch'
3. go to the console it worked
4. reboot
5. go to the console it did not work
