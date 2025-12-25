From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Thu, 25 Dec 2025 04:57:05 +0000
Message-ID: <440681.c3690873509@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3690873509
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:
```
       error: syntax error, unexpected '(', expecting INHERIT or '}'
       at /etc/nixos/generic/overlays/default.nix:52:7:
           51|       libvirt = super.libvirt.override { enableXen = false; };
           52|       (_: prevPkgs: { nix = prevPkgs.nixVersions.stable.overrideScope (final: prev: { nix-store = prev.nix-store.override { withAWS = false; }; })})
             |       ^
           53|       wireshark-cli = super.wireshark-cli.override { libpcap = super.libpcap.override { withBluez = false; }; };
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --dry-run' returned non-zero exit status 1.

```
