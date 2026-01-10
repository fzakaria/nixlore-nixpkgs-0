From: "statusfailed" <statusfailed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 10 Jan 2026 22:10:17 +0000
Message-ID: <449939.c3733608325@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3733608325
X-GitHub-Login: statusfailed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I also have this problem after upgrading my HP Zbook Ultra G1a to 25.11. when selecting an entry in the systemd bootloader, I just get a black screen (no cursor or any output whatsoever), then after <60s i'm back to the bootloader.

I tried to upgrade from this version of nixpkgs:
```nix
nixpkgs.url = "github:NixOS/nixpkgs/6c8f0cc";
```
with kernel `6.17.9` - this *works*.

### what doesn't work

as of today, using nixpkgs `25.05` or `25.11` instead of `6c8f0cc` both exhibit this problem. This happened on a few different kernels:

- 6.18.2
- 6.18.3
- 6.12
- a couple zen variants

I was also not able to boot with nixpkgs `5e90d1ff10fc39e0eae61348e1e8eec9bed7cd23` (2025-12-18) which i happened to use by accident.
