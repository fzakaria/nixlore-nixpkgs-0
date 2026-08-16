From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Sun, 16 Aug 2026 16:14:58 +0000
Message-ID: <551744.c5308391037@nixpkgs.nixlore.dev>
In-Reply-To: <551744@nixpkgs.nixlore.dev>
References: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744#issuecomment-5308391037
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that LD_LIBRARY_PATH is empty means either the configuration was never applied.

Yep, it's weird, i also have nix-ld enabled, you think it could causing interference with it?

> Have you tried logging out/in or a reboot?

Yeah, i just tried it, as I wasn't sure, i just rebooted, but still, nothing.

```console
$ env | grep LD
NIX_LD_LIBRARY_PATH=/run/current-system/sw/share/nix-ld/lib
NIX_LD=/run/current-system/sw/share/nix-ld/lib/ld.so
```

```console
$ uptime
 18:15:07  arriba  0:02,  1 user,  carga promedio: 0,17, 0,09, 0,03
```
