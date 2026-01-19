From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] signal-desktop: 7.84.0 -> 7.85.0
Date: Mon, 19 Jan 2026 17:28:08 +0000
Message-ID: <481684.r3679088650@nixpkgs.nixlore.dev>
In-Reply-To: <481684@nixpkgs.nixlore.dev>
References: <481684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481684#pullrequestreview-3679088650
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

GHA failure:
```
error: Cannot build '/nix/store/1dwdb2vz7hh83nb3cp6n2b228dkqspif-vm-test-run-signal-desktop.drv'.
       Reason: required system or feature not available
       Required system: 'aarch64-linux' with features {kvm, nixos-test}
       Current system: 'aarch64-linux' with features {benchmark, big-parallel, nixos-test, uid-range}
```
Verified manually that the test passes on aarch64-linux host.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
