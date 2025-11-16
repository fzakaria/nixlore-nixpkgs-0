From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin: drop
Date: Sun, 16 Nov 2025 20:21:20 +0000
Message-ID: <462329.c3539319924@nixpkgs.nixlore.dev>
In-Reply-To: <462329@nixpkgs.nixlore.dev>
References: <462329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462329#issuecomment-3539319924
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mfrischknecht name should be drop instead of remove as far as I know, rest is good, and thanks for this thorough research btw.

Thanks :) I actually debated that, but couldn't readily find a reference in the committing conventions and decided to look at the PR list for inspiration. On second thought, looking at actually merged PRs would have been the better idea ;)

I've updated the commit and the PR accordingly.

---

@infinisil Actually another update: I had another look at the updating/build fixing branch I had laying around, and this isn't _only_ a library as I had assumed (from the description [here](https://github.com/stevenlovegrove/Pangolin)). There are also tools packaged along with it:

```
$ ls /nix/store/lwja98s26bmhbs07z7a1w7i3fr1afr7k-pangolin-0.9.1/bin
Plotter  VideoConvert  VideoJsonPrint  VideoJsonTransform  VideoViewer
```

Of course, that doesn't change the fact that it has been unmaintained and broke recently. But it could mean that the binaries have some users out there... I don't know if there's an appropriate "call for maintainers" we could do first?
