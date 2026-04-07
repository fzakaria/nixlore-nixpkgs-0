From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Tue, 07 Apr 2026 21:33:22 +0000
Message-ID: <507139.c4202332434@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4202332434
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review:

```
--------- Report for 'aarch64-darwin' ---------
2 packages built:
lmstudio nixpkgs-manual
```

and built and ran the app too:

```
NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=2ff9c783ebda94cbcb09defcce64a222deb725cd#lmstudio" --impure

./result/Applications/LM\ Studio.app/Contents/MacOS/LM\ Studio
```

all good.
