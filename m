From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callHackageDirect: add optional candidate attribute
Date: Fri, 19 Sep 2025 17:19:44 +0000
Message-ID: <444084.c3313054393@nixpkgs.nixlore.dev>
In-Reply-To: <444084@nixpkgs.nixlore.dev>
References: <444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444084#issuecomment-3313054393
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can get treefmt simply by running nix-shell in the nixpkgs repo. Then just run `treefmt` and you are good to go.
```
~/pro/nixpkgs$ git status
On branch direct-hackage-candidate
nothing to commit, working tree clean
~/pro/nixpkgs$ git log -1
commit 22e10a5d5e2fb3e7290bbfe8ced92baef86fa322 (HEAD -> direct-hackage-candidate, my/direct-hackage-candidate)
Author: Daniil Iaitskov <dyaitskov@gmail.com>
Date:   Thu Sep 18 21:04:05 2025 +0300

    direct-hackage-candidate callHackageDirect optional candidate attribute
~/pro/nixpkgs$  nix-shell --cores 22 --verbose -j8
...
evaluating file '/nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/by-name/ll/llhttp/package.nix'
evaluating file '/nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/development/libraries/jemalloc/rust.nix'
evaluating file '/nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/development/libraries/jemalloc/default.nix'
downloading 'https://biomejs.dev/schemas/2.1.2/schema.json'...
```
It stucks on `schema.json`

@maralorn
