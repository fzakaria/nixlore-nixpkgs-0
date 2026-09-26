From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: fix inverted tun.device length assertion
Date: Sat, 26 Sep 2026 19:48:15 +0000
Message-ID: <565501.r5327182480@nixpkgs.nixlore.dev>
In-Reply-To: <565501@nixpkgs.nixlore.dev>
References: <565501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565501#pullrequestreview-5327182480
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR looks okay to me. Thanks :)

```
lighthouse: (finished: waiting for success: ping -c1 -W1 2001:db8::1, in 0.23 seconds)
lighthouse: waiting for unit nebula@tunless.service
lighthouse: (finished: waiting for unit nebula@tunless.service, in 0.34 seconds)
lighthouse: waiting for success: ss -lun | grep -q ':4243'
lighthouse: (finished: waiting for success: ss -lun | grep -q ':4243', in 0.67 seconds)
lighthouse: must fail: ip link show nebula.tunless-too-long
lighthouse # Device "nebula.tunless-too-long" does not exist.
lighthouse: (finished: must fail: ip link show nebula.tunless-too-long, in 0.24 seconds)
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
