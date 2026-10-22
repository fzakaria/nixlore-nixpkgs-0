From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Thu, 22 Oct 2026 10:26:17 +0000
Message-ID: <577117.c6338508178@nixpkgs.nixlore.dev>
In-Reply-To: <577117@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#issuecomment-6338508178
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux. Basic usage & browser integration works.

The new features of wayland auto-type and polkit quick unlock didn't work on my system, but i believe thats my system configuration issue rather than the package

Running the VM test, seems to get stuck at this stage:

```
> nix build ./nixpkgs#keepassxc.tests.keepassxc -L
...
vm-test-run-keepassxc> machine: sending key 'ret'
vm-test-run-keepassxc> machine: (finished: sending key 'ret', in 0.01 seconds)
vm-test-run-keepassxc> machine: waiting for Select key file to appear on screen
vm-test-run-keepassxc> machine: (finished: waiting for Select key file to appear on screen, in 8.00 seconds)
vm-test-run-keepassxc> machine: sending keys '/home/alice/foo.keyfile'
vm-test-run-keepassxc> machine: (finished: sending keys '/home/alice/foo.keyfile', in 0.23 seconds)
vm-test-run-keepassxc> machine: sending key 'ret'
vm-test-run-keepassxc> machine: (finished: sending key 'ret', in 0.01 seconds)
vm-test-run-keepassxc> machine: waiting for foo.kdbx \[Locked] - KeePassXC to appear on screen
vm-test-run-keepassxc> machine: (finished: waiting for foo.kdbx \[Locked] - KeePassXC to appear on screen, in 13.40 seconds)
vm-test-run-keepassxc> machine: sending key 'ret'
vm-test-run-keepassxc> machine: (finished: sending key 'ret', in 0.01 seconds)
vm-test-run-keepassxc> machine: waiting for foo.kdbx - KeePassXC to appear on screen
```
