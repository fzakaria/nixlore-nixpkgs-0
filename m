From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mistral-vibe: test failure
Date: Mon, 31 Aug 2026 14:57:59 +0000
Message-ID: <554404.c5480171712@nixpkgs.nixlore.dev>
In-Reply-To: <554404@nixpkgs.nixlore.dev>
References: <554404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554404#issuecomment-5480171712
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mistral-vibe 2.24.3` builds successfully on:
```
❯ nix flake metadata
[...]
├───home-manager-unstable: github:nix-community/home-manager/82c265faf4e3161d6015db07c9b0f1ee36a9029b?narHash=sha256-XmJmvk9rytTb7dCotO/aqR%2BYysB8HOqnprlOdv%2BLAF4%3D (2026-08-31 03:24:16)
│   └───nixpkgs follows input 'nixpkgs-unstable'
[...]
├───nixpkgs-unstable: https://releases.nixos.org/nixos/unstable/nixos-26.11pre1064150.d2f679497988/nixexprs.tar.xz?narHash=sha256-q/WSLUzcry6IHERr2wZ/Si63RvoHyez7AZ6P%2BoLDJ5k%3D (2026-08-29 21:32:09)
[...]
```
