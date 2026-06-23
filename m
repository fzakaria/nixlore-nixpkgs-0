From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.xarray: add pytest-xdist to speed up tests by 2x
Date: Tue, 23 Jun 2026 14:46:52 +0000
Message-ID: <534526.c4780427971@nixpkgs.nixlore.dev>
In-Reply-To: <534526@nixpkgs.nixlore.dev>
References: <534526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534526#issuecomment-4780427971
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix config show | grep cores` shows `cores = 0`, and I built this with this remote builder:

```
doronbehar@build-box.nix-community.org         x86_64-linux               /home/doron/.ssh/build-box.nix-community.org         1 1 kvm,big-parallel,nixos-test
```
