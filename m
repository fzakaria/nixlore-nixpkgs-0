From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: unbreak builds
Date: Thu, 01 Jan 2026 20:11:02 +0000
Message-ID: <475643.c3704066232@nixpkgs.nixlore.dev>
In-Reply-To: <475643@nixpkgs.nixlore.dev>
References: <475643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475643#issuecomment-3704066232
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Obviously, unsandboxed Linux systems exist so this is an unfixable problem, sent a revert.

Maybe I'm a bit confused here, but my linux system actually is sandboxed:
```
cat /etc/nix/nix.conf
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
sandbox = true
extra-sandbox-paths = /run/binfmt /nix/store/95gqsp9r17sr224akzywjj6mjghj7zns-qemu-aarch64-binfmt-P
extra-sandbox-paths = /nix/var/cache/ccache
[...]
```
