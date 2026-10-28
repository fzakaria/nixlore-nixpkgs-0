From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mistral-vibe
Date: Wed, 28 Oct 2026 17:54:28 +0000
Message-ID: <567218.c6476531260@nixpkgs.nixlore.dev>
In-Reply-To: <567218@nixpkgs.nixlore.dev>
References: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218#issuecomment-6476531260
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that mistral-vibe 3.0.2 builds on current nixos-unstable:

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261026.718f670`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2r7yqvb31l28wp02s63x06vfvgwqkyqw-source`

```
❯ nix flake metadata
[...]
├───nixpkgs: https://releases.nixos.org/nixos/26.05/nixos-26.05.12707.718f670e8453/nixexprs.tar.zst?narHash=sha256-b5F1sFDgU/kyvmlntbK77aB9KAQn2z4E07Wz20ZVnPM%3D (2026-10-26 11:43:41)
├───nixpkgs-unstable: https://releases.nixos.org/nixos/unstable/nixos-26.11pre1103272.31ecbaca1bde/nixexprs.tar.zst?narHash=sha256-yXRSdZdZZqccEL%2Bj11lc1gFG1f7V5j8N7oPBTHwf7n4%3D (2026-10-27 14:17:15)
[...]
```
