From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay with hardened profile: failed to mount /run/nixos-etc-metadata
Date: Mon, 29 Dec 2025 09:46:45 +0000
Message-ID: <474942.c3696011287@nixpkgs.nixlore.dev>
In-Reply-To: <474942@nixpkgs.nixlore.dev>
References: <474942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474942#issuecomment-3696011287
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause https://github.com/NixOS/nixpkgs/blob/fa972b1d29bb165bebc538c227a6e57f33631789/nixos/modules/profiles/hardened.nix#L87

should we add an error for incompatibility between hardened profile's boot.blacklistedKernelModules  with etc-overlay?
