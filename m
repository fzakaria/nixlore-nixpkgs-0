From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aube: 1.9.1 -> 1.26.0
Date: Sun, 12 Jul 2026 17:35:44 +0000
Message-ID: <539678.r4680454035@nixpkgs.nixlore.dev>
In-Reply-To: <539678@nixpkgs.nixlore.dev>
References: <539678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539678#pullrequestreview-4680454035
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i run `nix build github:Br1ght0ne/nixpkgs/aube-1.26.0#aube` to build and test it on my machine, and it works as expected.

The `generate-error-codes-docs` in the result needs to be removed, and also the checkFlags should add a note to hint it failed on x86_64-linux.

Thanks for your contribution. ❤️
