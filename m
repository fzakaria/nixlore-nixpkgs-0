From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.python-lsp-ruff
Date: Mon, 24 Aug 2026 01:00:55 +0000
Message-ID: <548631.c5389536345@nixpkgs.nixlore.dev>
In-Reply-To: <548631@nixpkgs.nixlore.dev>
References: <548631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548631#issuecomment-5389536345
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer reproduce this issue after updating nixpkgs to
`ffb3c9b700e759be2ef13237c9d8f953b32a1e46`.

I removed my local workaround that disabled `test_ruff_settings` and
`test_notebook_input`, and the full NixOS configuration now builds successfully.

Current package versions:

- Python: `3.14.7`
- python-lsp-ruff: `2.3.3`
- Ruff: `0.16.3`

It looks like the issue was resolved by the update from python-lsp-ruff `2.3.1`
to `2.3.3`.

System information
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260819.ffb3c9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jpnpv93s5ppfb1kbvfp8qa763vfb4fjb-source`
