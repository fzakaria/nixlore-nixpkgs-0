From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daisydisk: 4.3.1 -> 4.3.2
Date: Mon, 01 Dec 2025 07:42:27 +0000
Message-ID: <466741.r3523578938@nixpkgs.nixlore.dev>
In-Reply-To: <466741@nixpkgs.nixlore.dev>
References: <466741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466741#pullrequestreview-3523578938
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The auto-updater seems broken, something about hostPlatform.

@blackxored on what system did you run it? I just ran this on M1 Pro Mac on Sequoia 15.7.1 and had no issues
```bash
nix-shell maintainers/scripts/update.nix --argstr package daisydisk
```
Anyways, works fine
```
/nix/store/53cwmirql5czq59a63rizpfx2xxyj139-daisydisk-4.32
```
https://github.com/user-attachments/assets/422b1763-5962-4507-b049-a8edee7e982a

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
