From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-scan: 6.0.0b5 -> 6.0.0
Date: Thu, 01 Jan 2026 17:56:23 +0000
Message-ID: <475740.c3703948420@nixpkgs.nixlore.dev>
In-Reply-To: <475740@nixpkgs.nixlore.dev>
References: <475740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475740#issuecomment-3703948420
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like failures are because of the GHA environment. NixOS test passed on my machine.

```
       Reason: required system or feature not available
       Required system: 'aarch64-linux' with features {kvm, nixos-test}
       Current system: 'aarch64-linux' with features {benchmark, big-parallel, nixos-test, uid-range}
```

and

```
       Reason: required system or feature not available
       Required system: 'aarch64-linux' with features {}
       Current system: 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
