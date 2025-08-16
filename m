From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: shrink assets
Date: Sat, 16 Aug 2025 16:10:10 +0000
Message-ID: <434243.c3193760443@nixpkgs.nixlore.dev>
In-Reply-To: <434243@nixpkgs.nixlore.dev>
References: <434243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434243#issuecomment-3193760443
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ gh api /repos/nixos/nixpkgs/tarball/c1cff8190f39270290a7824534a8e7ae5c1666f1 | wc -c | numfmt --to=iec --suffix=B
45MB
```

Still about 2MiB chunkier than `release-25.05` but we have lots of levers to impact that. Thanks for the quick and effective PR @K900.
