From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Tue, 07 Oct 2025 18:15:01 +0000
Message-ID: <449587.c3378039256@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3378039256
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4:44 as a "cooler" time may even increase probabilities of schedule colisions?

This value is not used anywhere in Nixpkgs:
```console
$ rg '\<04:44\>'
```
> Anyway I think 4:40 is good enough for that concern, and better options would be other even more random time like 4:37.

Yes, 04:40 is fine, but I argue that 04:44 would be nicer. If we really cared about schedule collisions, we would use a prime number to prevent any overlap. But I have never seen anyone do this, so we do not need to go that far. Most schedules overlap with 00/05/10/15/20/30 intervals. Simply avoiding these should already be more than enough.
