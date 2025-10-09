From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Thu, 09 Oct 2025 19:45:02 +0000
Message-ID: <448477.c3387270912@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#issuecomment-3387270912
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please retarget to staging-nixos since this causes a rebuild of all nixos tests. Everything in there will usually be merged with the next kernel update, i.e. ~weekly.
> 
> See also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests
> 
> On a note about the content: how is this better than doing `systemd.timers.fstrim` yourself? The module-system is explicitly designed to do such customizations yourself.

The main reason is to have Persistent enabled by default.
If it's not enabled, the service might never/very rarely run in some situations.
