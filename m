From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix list-generations -p <profile>
Date: Fri, 13 Mar 2026 10:21:17 +0000
Message-ID: <499477.c4054093695@nixpkgs.nixlore.dev>
In-Reply-To: <499477@nixpkgs.nixlore.dev>
References: <499477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499477#issuecomment-4054093695
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target your PR to `staging-nixos` instead.

Also add one test to avoid regressions.

> I read through the contributing docs. I'd rather rely on CI to run tests for a change of this size, rather than trying to figure out how to run tests myself.

To test:

```
nix-build -A nixos-rebuild-ng
nix-build -A nixos-rebuild-ng.tests.linter
```

Otherwise it will be a really painful back-and-forth until we get everything fixed.
