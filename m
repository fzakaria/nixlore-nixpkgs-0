From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-pairs: 0.4.1 -> 0.5.0
Date: Fri, 29 May 2026 14:27:27 +0000
Message-ID: <523577.c4576271601@nixpkgs.nixlore.dev>
In-Reply-To: <523577@nixpkgs.nixlore.dev>
References: <523577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523577#issuecomment-4576271601
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~cc `@NixOS/nixpkgs-ci` not sure why we ended up with _two_ backport PRs here?~~
- https://github.com/NixOS/nixpkgs/pull/525581
- https://github.com/NixOS/nixpkgs/pull/525582

~~The workflow ran twice because there were two "labeling" events (one adding two backport labels, the other removing one of them).~~

~~Ideally, the backport job would recognize that a backport was already open.~~

EDIT: I'm blind. They were targeting different channels. I didn't spot that because the error in https://github.com/NixOS/nixpkgs/pull/523577#issuecomment-4575935707 made me think this commit wouldn't apply to `release-25.11`.
