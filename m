From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.61.1 -> 0.64.1
Date: Thu, 22 Oct 2026 04:46:13 +0000
Message-ID: <577184.c6332937275@nixpkgs.nixlore.dev>
In-Reply-To: <577184@nixpkgs.nixlore.dev>
References: <577184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577184#issuecomment-6332937275
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the embed CA for https://github.com/NixOS/nixpkgs/issues/576544. See also another solution: https://github.com/NixOS/nixpkgs/pull/576933

```console
> nix run github:zimbatm/nix-cacert-scan -- /nix/store/92yx92d0vqz4110c1sb51mg35cc4gzra-dprint-0.61.1
patterns: 309
files=1008 bytes=85728900 findings=1
dprint-0.61.1   /bin/dprint     141 roots       ECC G3,AAA

> nix run github:zimbatm/nix-cacert-scan -- /nix/store/98zvgk7bikrki0sc7pzsg8jrb667s7as-dprint-0.64.1
patterns: 309
files=1008 bytes=88579441 findings=1
dprint-0.64.1   /bin/dprint     117 roots
```
