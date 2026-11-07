From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] codechecker: Mark 6.28 as vulnerable
Date: Sat, 07 Nov 2026 23:47:12 +0000
Message-ID: <584573.r5815615614@nixpkgs.nixlore.dev>
In-Reply-To: <584573@nixpkgs.nixlore.dev>
References: <584573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584573#pullrequestreview-5815615614
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems to be a leaf package for nixpkgs:

```
$ rg "codechecker"
pkgs/by-name/co/codechecker/package.nix
17:  pname = "codechecker";
32:      url = "https://github.com/Ericsson/codechecker/commit/4d3dbc7e8248c4b1ddaa3885c26521458712de55.patch";
45:    distutils # required in python312 to call subcommands (see https://github.com/Ericsson/codechecker/issues/4350)
81:    homepage = "https://github.com/Ericsson/codechecker";
82:    changelog = "https://github.com/Ericsson/codechecker/releases/tag/v${version}";
```

So this seems okay to me. Thanks :)

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
