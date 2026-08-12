From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 18:56:08 +0000
Message-ID: <551635.c5271358258@nixpkgs.nixlore.dev>
In-Reply-To: <551635@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#issuecomment-5271358258
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@soywod happy to co-maintain this one if you want a second pair of hands.

We're both already in `maintainer-list.nix` and you're already on `meta.maintainers` here, so no separate `maintainers: add` commit needed, just the one line:

```nix
maintainers = with lib.maintainers; [
  soywod
  bobberb
];
```
