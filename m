From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.37.0
Date: Mon, 17 Nov 2025 14:31:34 +0000
Message-ID: <437003.c3542149975@nixpkgs.nixlore.dev>
In-Reply-To: <437003@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003#issuecomment-3542149975
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `2025-11-17 14:50:51 WARN could not load BTF specs from default location (/sys/kernel/btf/vmlinux): no BTF found for kernel version 6.15.10-asahi: not supported, try to load from candidate locations`

This should be the intended place to get the btf file, not the latter. It seems that the program tries to download the btf file corresponding to your kernel version, which may be a backup solution for some common distributions.

You should check if `CONFIG_DEBUG_INFO_BTF` is turned on for your kernel.
