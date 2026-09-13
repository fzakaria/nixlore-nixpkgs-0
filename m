From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/qemu-common: restore `x86_64-linux` support on `aarch64-darwin`
Date: Sun, 13 Sep 2026 00:28:21 +0000
Message-ID: <545991.r5188761101@nixpkgs.nixlore.dev>
In-Reply-To: <545991@nixpkgs.nixlore.dev>
References: <545991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545991#pullrequestreview-5188761101
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested:

```
$ nix-build -A nixosTests.nixos-test-driver.multi-arch-test
$ nix build --file . darwin.linux-builder-x86_64
```

Thank you!

Reviewed-by: booxter <booxter@users.noreply.github.com>
