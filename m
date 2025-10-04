From: "StoicDeveloper" <StoicDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: unexpected end-of-file while building steam-fhsenv-rootfs
Date: Sat, 04 Oct 2025 13:34:42 +0000
Message-ID: <448285.c3368239812@nixpkgs.nixlore.dev>
In-Reply-To: <448285@nixpkgs.nixlore.dev>
References: <448285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448285#issuecomment-3368239812
X-GitHub-Login: StoicDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies. Removing the nix cache and rebuilding fixed this error. The problem was unrelated to this package.
```
rm -rf ~/.cache/nix
sudo nixos-rebuild switch

```
