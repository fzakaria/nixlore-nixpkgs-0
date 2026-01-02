From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Fri, 02 Jan 2026 08:50:32 +0000
Message-ID: <455630.c3704772718@nixpkgs.nixlore.dev>
In-Reply-To: <455630@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#issuecomment-3704772718
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just wanted to point out a potential issue: there's a conflict at this line in the Trezor firmware: https://github.com/trezor/trezor-firmware/blob/main/python/pyproject.toml#L27 .
> The click version is currently set to 8.3.1, as noted here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/click/default.nix#L54 .

Fixed in https://github.com/NixOS/nixpkgs/pull/476172
