From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.10.6 -> 0.11.3
Date: Fri, 02 Oct 2026 06:15:06 +0000
Message-ID: <565963.c5946597429@nixpkgs.nixlore.dev>
In-Reply-To: <565963@nixpkgs.nixlore.dev>
References: <565963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565963#issuecomment-5946597429
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix run --impure --print-build-logs --refresh 'github:NixOS/nixpkgs?ref=pull/565963/head#entire' -- --version
Entire CLI 0.11.3
Go version: go1.27.1
OS/Arch: darwin/arm64
```

```
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.5) 2.34.8`
 - nixpkgs: `/nix/store/mkp6xi3vnvrllpmc17337m6sci9chm5l-source`
```
