From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Wed, 10 Dec 2025 17:16:53 +0000
Message-ID: <462164.c3638139114@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#issuecomment-3638139114
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh-session
$ nix-build -A tests.fetchgit.cached-prefetch-avoids-fetch
/nix/store/hjl47ibyjmhssx5h5fz7mbr4kp5mq8rx-cached-prefetch-avoids-fetch
$ nix-build -A tests.fetchgit.prefetch-git-no-add-path
/nix/store/5606zmpjmi0rmr9g0h1zkkmaly3mpnxk-nix-prefetch-git-no-add-path-salted-856qzn06dmv9
```

Both build on my x86_64 machine :|
