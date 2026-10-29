From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvx: init at 0-unstable-2026-10-04
Date: Thu, 29 Oct 2026 21:50:10 +0000
Message-ID: <570409.c6509135623@nixpkgs.nixlore.dev>
In-Reply-To: <570409@nixpkgs.nixlore.dev>
References: <570409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570409#issuecomment-6509135623
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix run --impure --print-build-logs --refresh 'github:NixOS/nixpkgs?ref=pull/570409/head#nvx' -- -h | tail --lines 2
options:
  -h, --help            show this help message and exit
```

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261027.f05535a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/apasl3kig275m2avsl6aqs3nznpbamxq-source`
```
