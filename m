From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Fri, 01 May 2026 18:39:15 +0000
Message-ID: <515095.c4360982278@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4360982278
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiage Yes that looks promising! The version conflict was one of the issues I had. I checked out that branch though and I'm getting on `nix develop .#usertest`:
```
 error: attribute 'nixos-test-driver' missing
       at /Users/pbynum/oss/nixos-test-driver-manual/flake.nix:97:17:
           96|               (pkgs.python3.withPackages (p: [
           97|                 p.nixos-test-driver
             |                 ^
           98|               ]))
```
