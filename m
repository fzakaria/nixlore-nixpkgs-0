From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Thu, 18 Sep 2025 18:01:40 +0000
Message-ID: <443828.c3308851437@nixpkgs.nixlore.dev>
In-Reply-To: <443828@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#issuecomment-3308851437
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and tested the package this way (on an `amd64` arch, see below):

```shell-session
$ uname -a
Linux XXX 6.16.4 #1-NixOS SMP PREEMPT_DYNAMIC Thu Aug 28 14:34:51 UTC 2025 x86_64 GNU/Linux
$ cd nixpkgs
$ nix-build -A mdbook-tabs
$ cd result/bin
$ ./mdbook-tabs help
```

And it displays the expected output.
