From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: restore 9p support for darwin; add darwin.linux-builder back to release blocker
Date: Sat, 12 Sep 2026 09:53:59 +0000
Message-ID: <562444.c5645161985@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5645161985
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change specific to the Linux builder wouldn't fix running NixOS tests or NixOS configuration VMs. It does seem better to keep the guest environment uniform across host platforms where possible - there's at least [an attempt](https://github.com/christhomas/virtiofsd) to port virtiofsd to macOS that could work - but the diff here doesn't seem like a major burden to fix a regression in an [explicitly-documented feature](https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests-requirements) that impacts people working with and on NixOS. Maybe @booxter would be willing to become a maintainer of the QEMU VM module to keep it working?
