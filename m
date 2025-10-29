From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0.0.1-unstable-2025-10-26 -> 0.0.1-unstable-2025-10-29
Date: Wed, 29 Oct 2025 16:17:04 +0000
Message-ID: <456746.c3462531790@nixpkgs.nixlore.dev>
In-Reply-To: <456746@nixpkgs.nixlore.dev>
References: <456746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456746#issuecomment-3462531790
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test defined in `passthru.tests` did not pass.

Interesting, the test passes on my machine.

```shellSession
$ nix-build -A nixosTests.servo
/nix/store/y1wszx17vpadzk93h57smdnagm9jq25q-vm-test-run-servo
```
