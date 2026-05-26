From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix build on Darwin
Date: Tue, 26 May 2026 06:08:43 +0000
Message-ID: <524323.c4540900478@nixpkgs.nixlore.dev>
In-Reply-To: <524323@nixpkgs.nixlore.dev>
References: <524323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524323#issuecomment-4540900478
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that the check phase fails, but running it from the nix-shell seems to work:

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-524323]$ /nix/store/9410l2mx63lqlv0p2z66lixsl4pi7v6j-rclone-1.74.2/bin/rclone --version
rclone v1.74.2
- os/version: darwin 26.4.1 (64 bit)
- os/kernel: 25.4.0 (arm64)
- os/type: darwin
- os/arch: arm64 (ARMv8 compatible)
- go/version: go1.26.3
- go/linking: dynamic
- go/tags: cmount
```
