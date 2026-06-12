From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.1 -> 1.2.6
Date: Fri, 12 Jun 2026 05:12:16 +0000
Message-ID: <528874.c4687673793@nixpkgs.nixlore.dev>
In-Reply-To: <528874@nixpkgs.nixlore.dev>
References: <528874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528874#issuecomment-4687673793
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- netbox faild (hence all dependents) to build because cross-web is failed to build on hydra, all platforms
https://hydra.nixos.org/eval/1826197?filter=cross-web&compare=1826185&full=#tabs-still-fail
- swh-export is faild to build, all platforms? (though in the most recent evaluation it was sucessfully built on x86_64-linux)
https://hydra.nixos.org/eval/1826185?filter=swh-export&compare=1826174&full=

- sigil on aarch64-darwin is due to qtwebkit
https://hydra.nixos.org/build/331044234

inventree on x86_64-linux and swh on aarch64-darwin is odd. They should build (at least they build on hydra).

I don't know the status of x86_64-darwin...
