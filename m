From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 15:38:50 +0000
Message-ID: <546382.c5106287665@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#issuecomment-5106287665
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree about the criticality levels entirely -- like @maralorn, I too think they're on the same level -- and yes, the sort of [progressive enhancement](https://en.wikipedia.org/wiki/Progressive_enhancement) that `nixpkgs-review` does is, I think, the best choice.

One is an optional tool that is useful to help during reviews, the other is one of the most critical tools that if broken leaves users with no way to change their configuration (technically you can run `nix build` and apply the `./result/bin/switch-to-configuration`, but this is incomplete since it would leave the user with no way to rollback).

Not trying to make less of `nixpkgs-review` here, it is a very useful tool, but `nixpkgs-review` and `nixos-rebuild` are not really comparable.
