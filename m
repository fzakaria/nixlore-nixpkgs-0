From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Sun, 14 Jun 2026 12:33:19 +0000
Message-ID: <530731.c4701756276@nixpkgs.nixlore.dev>
In-Reply-To: <530731@nixpkgs.nixlore.dev>
References: <530731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530731#issuecomment-4701756276
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for reviving the efforts on this. I was previously using https://github.com/Hythera/nix-zen-browser which has now seemingly been deleted.

I've deleted the repo as it was inactive. There is https://github.com/0xc000022070/zen-browser-flake which should do the same and is actually more polished.

>  Any chance we could add a `zen-browser-bin` option to this PR for those that want to avoid compiling firefox?

If the package is built by hydra there is no need to compile it. Hydra will build the browser and the output will be hosted on `cache.nixos.org`. When you try to run the browser it will fetch the built binary from the cache instead of compiling it on your computer.
