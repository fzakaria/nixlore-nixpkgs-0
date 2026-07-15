From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: drop orphaned `x86_64-darwin` packages
Date: Wed, 15 Jul 2026 04:20:07 +0000
Message-ID: <541159.r4700794411@nixpkgs.nixlore.dev>
In-Reply-To: <541159@nixpkgs.nixlore.dev>
References: <541159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541159#pullrequestreview-4700794411
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some other packages that have a separate darwin packages can be included in this PR (should probably also migrate them to by-name):

https://github.com/NixOS/nixpkgs/blob/c552e6d492ac42d6039dc92a4dd7d608aced167a/pkgs/development/compilers/fbc/mac-bin.nix#L34

https://github.com/NixOS/nixpkgs/blob/c552e6d492ac42d6039dc92a4dd7d608aced167a/pkgs/applications/networking/instant-messengers/ripcord/darwin.nix#L36

Defined in:

https://github.com/NixOS/nixpkgs/blob/c552e6d492ac42d6039dc92a4dd7d608aced167a/pkgs/top-level/all-packages.nix#L3259-L3263

https://github.com/NixOS/nixpkgs/blob/c552e6d492ac42d6039dc92a4dd7d608aced167a/pkgs/top-level/all-packages.nix#L9324-L9328

Nevermind, #541168 already does it
