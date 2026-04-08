From: "pikeas" <pikeas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Wed, 08 Apr 2026 14:53:48 +0000
Message-ID: <507675.c4207177098@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4207177098
X-GitHub-Login: pikeas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build github:nixos/nixpkgs/nixpkgs-unstable#uutils-coreutils-noprefix ; ls -li result/bin | head -n 5
total 1503360
4632118 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 [
4632169 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 arch
4632195 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 b2sum
4632271 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 base32
```

Different inodes. My system info is in the issue - is there any additional info I can provide to help us figure out why there's a discrepancy?
