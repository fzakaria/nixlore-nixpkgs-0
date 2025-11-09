From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umami: 2.19.0 -> 3.0.0
Date: Sun, 09 Nov 2025 22:06:45 +0000
Message-ID: <459931.c3508880023@nixpkgs.nixlore.dev>
In-Reply-To: <459931@nixpkgs.nixlore.dev>
References: <459931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459931#issuecomment-3508880023
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping MySQL support seems to be the only breaking change

Based on:

> Not adding anything to the 25.11 release notes because umami has never been available in 25.05.

...I'd say this doesn't even count as a breaking change, for the purposes of the 25.11 release. As far as 25.05→25.11 is concerned, this is a new package initialised at 3.0.0.

The only thing we'd want to be careful of is unexpectedly breaking other packages that depend on or integrate with umami, so close to 25.11 branch off. Based on the rebuild count, that seems unlikely.
