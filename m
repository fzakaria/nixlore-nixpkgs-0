From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add extraPackages to extend XDG_DATA_DIRS
Date: Wed, 08 Apr 2026 17:38:35 +0000
Message-ID: <507768.r4077041654@nixpkgs.nixlore.dev>
In-Reply-To: <507768@nixpkgs.nixlore.dev>
References: <507768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507768#pullrequestreview-4077041654
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both eval with

```console
$ nix eval --json -f nixos/release.nix closures.gnome
{
  "aarch64-linux": "/nix/store/4il9q8liy8k2bh3l9sp5wilnj44di2ar-nixos-system-nixos-26.05pre708350.gfedcba",
  "x86_64-linux": "/nix/store/p8fsdcyrvrmlnnd0d9jz4bf7abqdjy4i-nixos-system-nixos-26.05pre708350.gfedcba"
}
```

Reviewed-by: ConnorBaker <ConnorBaker@users.noreply.github.com>
