From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: don't restart import units on switch
Date: Mon, 07 Dec 2026 15:04:26 +0000
Message-ID: <598137.c7486195530@nixpkgs.nixlore.dev>
In-Reply-To: <598137@nixpkgs.nixlore.dev>
References: <598137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598137#issuecomment-7486195530
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to update my laptop (master `2adefdc7` -> `2610b126`) and I get

```
error: The option `boot.initrd.systemd.services.zfs-import-rpool.restartIfChanged' does not exist. Definition values:
- In `/nix/store/lz7saq211z8a3xqfn8ksyg5jvm50m1d1j-source/nixos-modules/tasks/filesystems/zfs.nix': false
```

Any idea what might be going on here?
