From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 26.05] consul: 2.0.4 -> 2.1.0, use finalAttrs, add versionCheck
Date: Tue, 27 Oct 2026 19:12:06 +0000
Message-ID: <579719.r5672862371@nixpkgs.nixlore.dev>
In-Reply-To: <579719@nixpkgs.nixlore.dev>
References: <579719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579719#pullrequestreview-5672862371
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not actually build:

```
go: go.mod requires go >= 1.26.10 (running go 1.26.8; GOTOOLCHAIN=local)
```

Will be possible after these land:

* https://github.com/NixOS/nixpkgs/pull/576399
* https://github.com/NixOS/nixpkgs/pull/575490
