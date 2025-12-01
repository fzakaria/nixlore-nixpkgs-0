From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}.tt-rss: drop
Date: Mon, 01 Dec 2025 16:44:34 +0000
Message-ID: <448401.c3597638319@nixpkgs.nixlore.dev>
In-Reply-To: <448401@nixpkgs.nixlore.dev>
References: <448401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448401#issuecomment-3597638319
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't even resurrect the service module from 25.05 using
```
"${oldNixpkgs}/nixos/modules/services/web-apps/tt-rss.nix"
```
 because
```
error: The option `services.tt-rss' in module `/nix/store/z1dcmczhn4abgvm94nqmdm1lc4i2df4f-nixos-25.11/nixos/nixos/modules/rename.nix' would be a parent of the following options, but its type `<no description>' does not support nested options.
```
