From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on darwin
Date: Fri, 14 Nov 2025 21:32:33 +0000
Message-ID: <461651.c3534656624@nixpkgs.nixlore.dev>
In-Reply-To: <461651@nixpkgs.nixlore.dev>
References: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651#issuecomment-3534656624
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it. 

This only affects the tests: the actual binary builds and runs fine. I'm not familiar with the channel release process, but adding a `dontCheck` [here](https://github.com/NixOS/nixpkgs/blob/5eecbe3b207f303e5c5560b83b179d6708fefc5a/pkgs/development/haskell-modules/configuration-common.nix#L3914) is an option if we can't figure this one out quickly enough.
