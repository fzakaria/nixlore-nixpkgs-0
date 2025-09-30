From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 18:30:49 +0000
Message-ID: <447402.c3353342132@nixpkgs.nixlore.dev>
In-Reply-To: <447402@nixpkgs.nixlore.dev>
References: <447402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447402#issuecomment-3353342132
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: does the release test still cover various implementations of nix, e.g. lix & snix? I know historically they haven't had full parity with builtins, e.g. lix doesn't (didn't?) have `builtins.warn`.

IIUC, https://gerrit.lix.systems/c/lix/+/2248 is supposed to, or will, fix this.

> This makes me wonder if they have full parity with the prelude.

Good point. I suggest halting merging of the remaining PRs until we know the answer to this, although they can still be reviewed. I marked them as draft to indicate this.

Since I am unfamiliar with Lix, pinging the following people hopefully brings more qualified people into the discussion: @lf-, @Qyriad.

Seems like this is not a totally "safe" PR after all:

> I've been burned merging "safe" PRs in the `nixos/` directory several times before. If you split the PR as asked, it will reduce the scope and I will be able to merge those.
>
> -- https://github.com/NixOS/nixpkgs/pull/444432#issuecomment-3349363702

Hopefully, my lack of experience and foresight with such large-scale projects has not caused any trouble. If it did, feel free to revert https://github.com/NixOS/nixpkgs/pull/447401 and https://github.com/NixOS/nixpkgs/pull/447402 ASAP.
