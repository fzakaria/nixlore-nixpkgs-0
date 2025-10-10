From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Fri, 10 Oct 2025 15:46:14 +0000
Message-ID: <448477.c3390861160@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#issuecomment-3390861160
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If it's not enabled, the service might never/very rarely run in some situations.
> 
> This doesn't change my point though: if that's the case, you could still just set `Persistent=yes` on the service and if people don't want it, they can still turn it off.

What I am saying is that having Persistent=True is a much better default value for anyone who does not explicitly investigate how the service is configured.

This just matches what upstream has been doing all along, I don't see why we should intentionally deviate:
https://github.com/util-linux/util-linux/blob/db0efab5c3e13794ae79fcb3db8371e3af510169/sys-utils/fstrim.timer#L10
