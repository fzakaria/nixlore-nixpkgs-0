From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 11:45:06 +0000
Message-ID: <525323.c4767898668@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4767898668
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not true. They should be the same version.

In that case we could do the same plan, but on a separate branch. And merge it with master when we finish updating all packages.

Although I realized that it might likely make things easier if we postpone updating to 3.24.0 for a few months. Some of the upstreams might move from `use coq` to `use rocq` without nixpkgs maintainers having to do anything. (As the best way to solve the problem is to do nothing and wait for it to solve by itself).
