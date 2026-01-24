From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonoid: 0.3.10 -> 0.3.21
Date: Sat, 24 Jan 2026 16:10:15 +0000
Message-ID: <482745.c3794928179@nixpkgs.nixlore.dev>
In-Reply-To: <482745@nixpkgs.nixlore.dev>
References: <482745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482745#issuecomment-3794928179
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! Would you share logs about the aarch64-linux package build?

```
error: Cannot build '/nix/store/3kpy5v5v270763sz8k7jl0pwhzrha748-harmonoid-linux-aarch64.tar.gz.drv'.
       Reason: required system or feature not available
       Required system: 'aarch64-linux' with features {}
       Current system: 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
error: Cannot build '/nix/store/xkhql5nyn2qpwlg78glwi6c9bzmx6g3q-harmonoid-0.3.21.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dfljkvscj70lql36zxh5y5d89l5kscib-harmonoid-0.3.21
error: Cannot build '/nix/store/5inbsh6n31066gy1c4r2qk0rrcvjds39-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jjnf1003ay1k621f7fnmccs3ph9ji47m-review-shell
```

Is this to be expected? Do I need to enable aarch64 emulation or something of the sort?
