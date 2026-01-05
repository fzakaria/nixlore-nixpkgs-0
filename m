From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Mon, 05 Jan 2026 16:51:54 +0000
Message-ID: <477049.c3711266528@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-3711266528
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested `virt-manager` since I personally use it, and it relies on `libvirtd` for at least qemu from my understanding.

Ok, if you run everything on one system, then I think you're right.

I mostly use virt-manager (client GUI) towards a remote libvirtd instance, and in that case I think only libvirtd and not virt-manager depend on iptables.
