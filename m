From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: 11.21 -> 11.23
Date: Mon, 30 Nov 2026 18:26:04 +0000
Message-ID: <590608.c7287843215@nixpkgs.nixlore.dev>
In-Reply-To: <590608@nixpkgs.nixlore.dev>
References: <590608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590608#issuecomment-7287843215
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> - vinegar

In the upstream kombucha release (Specialized wine build for vinegar) [cites](https://github.com/vinegarhq/kombucha/commit/2ff43986809f6ffceea24355af46fbf6e43bce8e) that the existing patches are incompatible with this Wine build. 
Afterwards, the developers decided to downgrade wine to 11.22 due to a "regression that would need further investigation" in this [commit](https://github.com/vinegarhq/kombucha/commit/7e443243989571011fe1937458a843b33429f978). 

I'll be pushing a fix for this as soon as I can. (I don't know why this message came out like this, sorry but it's my first time doing things in a big project)
