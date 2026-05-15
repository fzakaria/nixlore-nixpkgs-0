From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spades: fix build with gcc 15
Date: Fri, 15 May 2026 18:10:35 +0000
Message-ID: <520341.r4300283311@nixpkgs.nixlore.dev>
In-Reply-To: <520341@nixpkgs.nixlore.dev>
References: <520341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520341#pullrequestreview-4300283311
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `spades` builds on `x86_64-linux`
- Verified that `$out/bin/spades.py --test` passes on `x86_64-linux`, which is supposed to "test your SPAdes installation" as described in the project's [quick start](https://github.com/ablab/spades/blob/49c625711f5c6e4f0a5fb732eb389d59fa19bee9/README.md#quick-start)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
