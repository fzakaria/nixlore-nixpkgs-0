From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openloco: add mainProgram
Date: Mon, 19 Jan 2026 12:11:18 +0000
Message-ID: <481584.r3677794338@nixpkgs.nixlore.dev>
In-Reply-To: <481584@nixpkgs.nixlore.dev>
References: <481584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481584#pullrequestreview-3677794338
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi @mio-19

I'm noticing that the derivation as a `data` sub folder within `$out/bin`, it would be nice to put it in a better place. 

```
├── $out/
│   ├──  bin
│   │    └── data
│   └── OpenLoco
├── include
│   └── sfl
└── share
```
hmm maybe in `share`? what do you think? 
Not a blocker for this pr of coure

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
