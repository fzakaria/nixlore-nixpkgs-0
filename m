From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovn: 25.09.0 -> 25.09.1
Date: Sat, 13 Dec 2025 03:22:24 +0000
Message-ID: <470037.c3648839498@nixpkgs.nixlore.dev>
In-Reply-To: <470037@nixpkgs.nixlore.dev>
References: <470037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470037#issuecomment-3648839498
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that it’s recommended to use fetchpatch2 with the fullindex URL parameter with GitHub patches

I've actually heard it both ways, including from folks I very much respect in these matters, for example @emilazy, and our documentation is formulated such that it allows / encourages using `fetchpatch` for GitHub:

```
> Depending on the patch source it is possible to expand the commit hash, in which case using `fetchpatch2` is acceptable (e.g. GitHub supports appending `?full_index=1` to the URL, as seen above).
```

...which can / should be read as `fetchpatch2 is acceptable (but not preferred)`. Considering this, I'd like to stick to `fetchpatch` that does not require an (ugly) `full_index=1` suffix.

It would be nice to clarify the documentation though because as it stands it's quite ambiguous, leaving contributors confused as to what is the actual preference.
