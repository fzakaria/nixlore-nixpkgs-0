From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 19:32:46 +0000
Message-ID: <548582.r4892298017@nixpkgs.nixlore.dev>
In-Reply-To: <548582@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#pullrequestreview-4892298017
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally looks good, and nicer than my PR

* #542348

which I now closed in favour of this.

Maybe @benaryorg can also check it.

I don't like the commit messages

```
ceph: fix build
python3Packages.cython_0: cleanup, fix
```

as those could be written on a lot of commits.
It would be nicer if they if they said e.g.

```
ceph: fix build with arrow-cpp 24
python3Packages.cython_0: cleanup, fix Cython version
```

so that when looking at the history, one can see what a given commit was roughly about.
