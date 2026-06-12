From: "sharpchen" <sharpchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Fri, 12 Jun 2026 01:46:21 +0000
Message-ID: <521218.c4686597025@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4686597025
X-GitHub-Login: sharpchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the update. After this update blesh started to yell on shell launch, I didn't change my blesh config, is there certain migration step I should follow? Thanks in advance.

```
mkdir: cannot create directory ‘/nix/store/114v0nnkljag4a82sj0v86kqihyqgq9m-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/run/sharpchen@nixos’: Read-only file system
ble.sh: failed to create a directory '/nix/store/114v0nnkljag4a82sj0v86kqihyqgq9m-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/run/sharpchen@nixos'.
```

My blesh config: https://github.com/sharpchen/nix-config/blob/67a464f8248ebc167ec104dfc3be023c082e0566/packages/cli/shell/bash.nix#L8-L8
