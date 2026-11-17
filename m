From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Tue, 17 Nov 2026 06:32:21 +0000
Message-ID: <515773.c6940688599@nixpkgs.nixlore.dev>
In-Reply-To: <515773@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#issuecomment-6940688599
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IgnoreOnIsolate=
>     Takes a boolean argument. If true, this unit will not be stopped
>     when isolating another unit. Defaults to false for service, target,
>     socket, timer, and path units, and true for slice, scope, device,
>     swap, mount, and automount units.

I'm not sure why you'd want `isolate` over `start`, but it makes sense to me, you really don't want to stop the network.
