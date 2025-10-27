From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] malt: fix build with cmake4
Date: Mon, 27 Oct 2025 17:15:42 +0000
Message-ID: <455989.c3452449811@nixpkgs.nixlore.dev>
In-Reply-To: <455989@nixpkgs.nixlore.dev>
References: <455989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455989#issuecomment-3452449811
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There already is an upstream commit fixing this [memtt/malt@ffbc9f3](https://github.com/memtt/malt/commit/ffbc9f30ba82f080645b2de37b1a7d9f2a2e0d24) Just updating the package from `1.2.6` to `1.4.1` should be enough

The current version in nixpkgs cannot apply that patch because it is older. 

My motivation is to get this building again (see https://hydra.nixos.org/build/310415786), I fixed 130+ packages so I did not have time to bump a few packages that might have non-trivial updates, or that might break functionality if hastily implemented, and I am not the maintainer of that package after all.

You are more than welcome to open a PR to update it to 1.4.1 and we can merge that instead.
