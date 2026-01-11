From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sun, 11 Jan 2026 02:16:24 +0000
Message-ID: <466473.c3733835377@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733835377
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to enable nftables for nftables to be available. Hence:
> 
> * [nixos/nftables: enable by default if kernel >= 6.17 #477049](https://github.com/NixOS/nixpkgs/pull/477049)

This is only needed (somehow) for the default package selection logic before this PR (https://github.com/NixOS/nixpkgs/pull/466473)
