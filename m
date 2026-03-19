From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Thu, 19 Mar 2026 16:16:52 +0000
Message-ID: <496960.c4091390190@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4091390190
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should I migrate nim_lk to `buildNimPackage`?
> 
> No you should not. It builds and the package is written with the sbom generation in mind. So long as `buildNimSbom` and `nim_lk` exists in `nixpkgs` it should use `buildNimSbom`.
> 
> > Nim_lk is broken when you run it augh... From a simple nix build -f . nim_lk.src --no-link Need a better system I feel,
> 
> I can't reproduce this using the most recent commits before the last force push with stdenv changes.
### Nix info:
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
