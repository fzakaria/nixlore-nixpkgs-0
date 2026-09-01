From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 04:45:44 +0000
Message-ID: <557896.r5072775181@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#pullrequestreview-5072775181
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is impressive work. Love the split of the branch. A lot of it is, frankly, over my head (around bootstrap and such), but I think I found a few bugs on the edges worth taking a look.

So far I was able to build linux `swift` only (I have relatively weak darwin fleet so I'll have darwin available for me to poke at tomorrow only). So this is very limited look at the actual output.

Also, since you put so much effort into making each commit independently consistent and non-breaking, maybe you'd want to squash those two:

```
19bb29ce9cc1 swiftPackages_ng: rename to swiftPackages
d2d356b7caac swiftPackages: delete Swift 5.10.1 package set
```

Since `d2d356b7caac` breaks the tree; which is then restored to normal by `19bb29ce9cc1`.
