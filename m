From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go,buildGoModule: 1.24 -> 1.25; go_1_23,buildGo123Module: remove
Date: Mon, 18 Aug 2025 10:46:24 +0000
Message-ID: <433348.c3196140875@nixpkgs.nixlore.dev>
In-Reply-To: <433348@nixpkgs.nixlore.dev>
References: <433348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433348#issuecomment-3196140875
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj did you find a solution for etcd?

Thanks for asking.

1) ~~Nixpkgs: Bump etcd (3.6) to etcd-main branch (unreleased). And mark 3.4/3.5 as broken/remove.~~
2) ~~On my fork: Git revert Go 1.23 removal.~~
3) Merge: https://github.com/NixOS/nixpkgs/pull/435055
