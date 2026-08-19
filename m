From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-rss-feed: 1.8.1 -> 1.10.1
Date: Wed, 19 Aug 2026 11:20:22 +0000
Message-ID: <554252.r4971530891@nixpkgs.nixlore.dev>
In-Reply-To: <554252@nixpkgs.nixlore.dev>
References: <554252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554252#pullrequestreview-4971530891
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested using

```sh
nix build github:r-ryantm/nixpkgs/9a4db9cccca5d353e71b403b3a1211412caf3642#mdbook-rss-feed-full

cd project_using_it
PATH="/nix/store/rg3jqc2vhqahyirm8f8r8vn157acwbnd-mdbook-rss-feed-1.10.1/bin:$PATH" mdbook build
```

I see the expected outputs added by the new version

```txt
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss.xml (4575 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss2.xml (3347 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss3.xml (4651 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss4.xml (9454 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss5.xml (6132 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss6.xml (6903 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss7.xml (6090 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss8.xml (3622 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss9.xml (5825 bytes)
Writing RSS page /home/pinage404/Project/mine/git-gamble/docs/src/rss10.xml (1748 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed.json (4581 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed2.json (3190 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed3.json (4537 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed4.json (9451 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed5.json (6050 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed6.json (6831 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed7.json (5994 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed8.json (3470 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed9.json (5734 bytes)
Writing JSON page /home/pinage404/Project/mine/git-gamble/docs/src/feed10.json (1570 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom.xml (5975 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom2.xml (4055 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom3.xml (5871 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom4.xml (12150 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom5.xml (7666 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom6.xml (8637 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom7.xml (7680 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom8.xml (4442 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom9.xml (7355 bytes)
Writing Atom page /home/pinage404/Project/mine/git-gamble/docs/src/atom10.xml (1982 bytes)
```

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
