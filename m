From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] virtualbox: patch high cpu usage with NAT networking
Date: Mon, 22 Dec 2025 17:14:07 +0000
Message-ID: <473146.r3604924427@nixpkgs.nixlore.dev>
In-Reply-To: <473146@nixpkgs.nixlore.dev>
References: <473146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473146#pullrequestreview-3604924427
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Already tested as part of https://github.com/NixOS/nixpkgs/pull/472783

> More, tested after cherry-picking that commit onto [current `nixos-25.11`](https://github.com/NixOS/nixpkgs/tree/c6f52ebd45e5925c188d1a20119978aa4ffd5ef6):
> 
> - [x] NAT networking still operates (can access websites from within the VM via a NAT-configured NIC)
> - [x] even with active NAT networking, the host CPU remains idle as long as the VM is idle

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
