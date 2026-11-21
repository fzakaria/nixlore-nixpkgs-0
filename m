From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Sat, 21 Nov 2026 11:45:48 +0000
Message-ID: <590812.c7062110069@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#issuecomment-7062110069
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the hydra passes on darwin and 1.30.0.

```console
> hydra-check shogihome --arch aarch64-darwin
Build Status for shogihome.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/shogihome.aarch64-darwin
✔              shogihome-1.30.0  2026-11-20  https://hydra.nixos.org/build/354359908
✖ (Failed)     shogihome-1.29.1  2026-11-19  https://hydra.nixos.org/build/354267047
✔              shogihome-1.29.1  2026-11-15  https://hydra.nixos.org/build/353476521
✔              shogihome-1.29.1  2026-11-11  https://hydra.nixos.org/build/352912018
```
